import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEFAULT_SPEC = os.path.join(ROOT, "openapi", "garmin-personal-api.json")
MODELS_DIR = os.path.join(ROOT, "Sources", "GarminPersonalAPI", "Models", "Generated")
FIXTURES_DIR = os.path.join(ROOT, "Tests", "GarminPersonalAPITests", "Fixtures")
CATALOG_PATH = os.path.join(ROOT, "Tests", "GarminPersonalAPITests", "Generated", "FixtureCatalog.swift")
OVERRIDES_PATH = os.path.join(ROOT, "Scripts", "spec-overrides.json")

RENAMES = {"UUID": "GarminUUIDValue"}
SCALAR_FALLBACK = {"LocalTime", "ConnectDate", "ConnectTimestamp"}

SWIFT_KEYWORDS = {
    "associatedtype", "class", "deinit", "enum", "extension", "fileprivate", "func", "import", "init",
    "inout", "internal", "let", "open", "operator", "private", "precedencegroup", "protocol", "public",
    "rethrows", "static", "struct", "subscript", "typealias", "var", "break", "case", "catch", "continue",
    "default", "defer", "do", "else", "fallthrough", "for", "guard", "if", "in", "repeat", "return",
    "throw", "switch", "where", "while", "as", "Any", "false", "is", "nil", "self", "Self", "super",
    "throws", "true", "try", "Type", "Protocol",
}

FIXED_DATE = "2026-01-15"
FIXED_DATE_TIME = "2026-01-15T07:30:00.0"
FIXED_TIME = "07:30:00"
FIXED_UUID = "3f2504e0-4f89-11d3-9a0c-0305e82c3301"


def type_name(name):
    return RENAMES.get(name, name)


def ref_name(ref):
    return type_name(ref.split("/")[-1])


def identifier(name):
    ident = re.sub(r"[^A-Za-z0-9_]", "_", name)
    if not ident or ident[0].isdigit():
        ident = "_" + ident
    if ident in SWIFT_KEYWORDS:
        ident = "`" + ident + "`"
    return ident


def unwrap(prop):
    if "allOf" in prop and len(prop["allOf"]) == 1 and "$ref" in prop["allOf"][0]:
        merged = dict(prop)
        del merged["allOf"]
        merged["$ref"] = prop["allOf"][0]["$ref"]
        return merged
    return prop


def classify(prop):
    prop = unwrap(prop)
    if "$ref" in prop:
        return ("scalar", ref_name(prop["$ref"]))
    kind = prop.get("type")
    if kind == "integer":
        return ("scalar", "Int")
    if kind == "number":
        return ("scalar", "Double")
    if kind == "boolean":
        return ("scalar", "Bool")
    if kind == "string":
        return ("scalar", "String")
    if kind == "array":
        inner_kind, inner_type = classify(prop.get("items", {}))
        if inner_kind == "array":
            return ("array", "[" + inner_type + "]")
        if inner_kind == "dictionary":
            return ("array", "[String: " + inner_type + "]")
        return ("array", inner_type)
    if kind == "object":
        extra = prop.get("additionalProperties")
        if isinstance(extra, dict) and extra:
            inner_kind, inner_type = classify(extra)
            if inner_kind == "array":
                return ("dictionary", "[" + inner_type + "]")
            return ("dictionary", inner_type)
        return ("scalar", "JSONValue")
    return ("scalar", "JSONValue")


def swift_type(kind, inner):
    if kind == "array":
        return "[" + inner + "]"
    if kind == "dictionary":
        return "[String: " + inner + "]"
    return inner


def decode_call(kind, inner, key):
    if kind == "array":
        return "container.lenientArray(%s.self, forKey: .%s)" % (inner, key)
    if kind == "dictionary":
        return "container.lenientDictionary(%s.self, forKey: .%s)" % (inner, key)
    return "container.lenient(%s.self, forKey: .%s)" % (inner, key)


def render_model(name, schema):
    swift_name = type_name(name)
    props = []
    for json_key, prop in schema.get("properties", {}).items():
        kind, inner = classify(prop)
        props.append((json_key, identifier(json_key), kind, inner))

    lines = ["import Foundation", "", "public struct %s: Codable, Sendable, Hashable {" % swift_name]
    for json_key, ident, kind, inner in props:
        lines.append("    public var %s: %s?" % (ident, swift_type(kind, inner)))
    lines.append("")
    if props:
        lines.append("    public init(")
        params = ["        %s: %s? = nil" % (ident, swift_type(kind, inner)) for _, ident, kind, inner in props]
        lines.append(",\n".join(params))
        lines.append("    ) {")
        for _, ident, _, _ in props:
            bare = ident.strip("`")
            lines.append("        self.%s = %s" % (bare, ident))
        lines.append("    }")
    else:
        lines.append("    public init() {}")
    lines.append("")
    lines.append("    enum CodingKeys: String, CodingKey {")
    for json_key, ident, _, _ in props:
        if ident.strip("`") == json_key:
            lines.append("        case %s" % ident)
        else:
            lines.append("        case %s = %s" % (ident, json.dumps(json_key)))
    lines.append("    }")
    lines.append("")
    lines.append("    public init(from decoder: any Decoder) throws {")
    if name in SCALAR_FALLBACK:
        lines.append("        if let scalar = ScalarFallback.scalar(from: decoder) {")
        lines.append("            self = Self(scalarFallback: scalar)")
        lines.append("            return")
        lines.append("        }")
    lines.append("        let container = try decoder.container(keyedBy: CodingKeys.self)")
    for _, ident, kind, inner in props:
        bare = ident.strip("`")
        lines.append("        self.%s = %s" % (bare, decode_call(kind, inner, ident)))
    lines.append("    }")
    lines.append("}")
    return "\n".join(lines) + "\n"


class FixtureBuilder:
    def __init__(self, schemas):
        self.schemas = schemas
        self.counter = 0

    def next_number(self):
        self.counter += 1
        return self.counter

    def scalar_example(self, prop, json_key):
        kind = prop.get("type")
        example = prop.get("example")
        fmt = prop.get("format")
        if kind == "integer":
            if isinstance(example, bool):
                example = None
            if isinstance(example, (int, float)) and float(example).is_integer():
                return int(example)
            return self.next_number()
        if kind == "number":
            if isinstance(example, bool):
                example = None
            if isinstance(example, (int, float)):
                return float(example) + 0.0 if isinstance(example, float) else int(example)
            return self.next_number() + 0.5
        if kind == "boolean":
            if isinstance(example, bool):
                return example
            return True
        if kind == "string":
            if "enum" in prop and prop["enum"]:
                return prop["enum"][0]
            if isinstance(example, str):
                return example
            if fmt == "date":
                return FIXED_DATE
            if fmt == "date-time":
                return FIXED_DATE_TIME
            if fmt == "time":
                return FIXED_TIME
            if fmt == "uuid":
                return FIXED_UUID
            return json_key + "-value"
        return None

    def value_for(self, prop, json_key, depth):
        prop = unwrap(prop)
        if "$ref" in prop:
            target = prop["$ref"].split("/")[-1]
            value = self.object_for(target, depth + 1)
            example = prop.get("example")
            if isinstance(example, dict):
                target_props = self.schemas[target].get("properties", {})
                for key, item in example.items():
                    if key in target_props and self.compatible(target_props[key], item):
                        value[key] = item
            return value
        kind = prop.get("type")
        if kind == "array":
            items = unwrap(prop.get("items", {}))
            if items.get("type") == "array" and unwrap(items.get("items", {})).get("type") == "object":
                return [[1767853800000, self.next_number()], [1767853860000, None]]
            return [self.value_for(items, json_key, depth)]
        if kind == "object":
            extra = prop.get("additionalProperties")
            if isinstance(extra, dict) and extra:
                return {"overall": self.value_for(extra, json_key, depth)}
            return {"key": "value", "number": self.next_number()}
        return self.scalar_example(prop, json_key)

    def compatible(self, prop, value):
        kind = unwrap(prop).get("type")
        if kind == "string":
            return isinstance(value, str)
        if kind == "integer":
            return isinstance(value, int) and not isinstance(value, bool)
        if kind == "number":
            return isinstance(value, (int, float)) and not isinstance(value, bool)
        if kind == "boolean":
            return isinstance(value, bool)
        return False

    def object_for(self, name, depth=0):
        schema = self.schemas[name]
        result = {}
        for json_key, prop in schema.get("properties", {}).items():
            result[json_key] = self.value_for(prop, json_key, depth)
        example = schema.get("example")
        if isinstance(example, dict):
            for key, item in example.items():
                if key in schema.get("properties", {}) and self.compatible(schema["properties"][key], item):
                    result[key] = item
        return result


def render_catalog(names):
    lines = [
        "import Foundation",
        "@testable import GarminPersonalAPI",
        "",
        "let generatedModelRoundTrips: [String: @Sendable (Data) throws -> FixtureRoundTrip] = [",
    ]
    for name in names:
        lines.append('    "%s": { try FixtureRoundTrip(%s.self, data: $0) },' % (name, name))
    lines.append("]")
    return "\n".join(lines) + "\n"


def reset_dir(path, pattern):
    if os.path.isdir(path):
        for entry in os.listdir(path):
            if entry.endswith(pattern):
                os.remove(os.path.join(path, entry))
    os.makedirs(path, exist_ok=True)


def apply_overrides(schemas, path):
    if not os.path.exists(path):
        return 0
    with open(path, encoding="utf-8") as handle:
        overrides = json.load(handle)
    count = 0
    for name, override in overrides.get("schemas", {}).items():
        if name not in schemas:
            raise SystemExit("override for unknown schema: " + name)
        properties = schemas[name].setdefault("properties", {})
        for key, prop in override.get("properties", {}).items():
            properties[key] = prop
            count += 1
    return count


def main():
    spec_path = sys.argv[1] if len(sys.argv) > 1 else DEFAULT_SPEC
    with open(spec_path, encoding="utf-8") as handle:
        spec = json.load(handle)
    schemas = spec["components"]["schemas"]
    overridden = apply_overrides(schemas, OVERRIDES_PATH)

    reset_dir(MODELS_DIR, ".swift")
    reset_dir(FIXTURES_DIR, ".json")
    os.makedirs(os.path.dirname(CATALOG_PATH), exist_ok=True)

    names = []
    for name in sorted(schemas):
        swift_name = type_name(name)
        names.append(swift_name)
        with open(os.path.join(MODELS_DIR, swift_name + ".swift"), "w", encoding="utf-8") as handle:
            handle.write(render_model(name, schemas[name]))
        fixture = FixtureBuilder(schemas).object_for(name)
        with open(os.path.join(FIXTURES_DIR, swift_name + ".json"), "w", encoding="utf-8") as handle:
            json.dump(fixture, handle, indent=2, sort_keys=True)
            handle.write("\n")

    with open(CATALOG_PATH, "w", encoding="utf-8") as handle:
        handle.write(render_catalog(names))

    print("models: %d, fixtures: %d, overridden properties: %d" % (len(names), len(names), overridden))


if __name__ == "__main__":
    main()
