import argparse
import os
import re
import sys
import zipfile
import xml.etree.ElementTree as ET

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEFAULT_PROFILE = os.path.join(ROOT, "fit-sdk", "Profile.xlsx")
OUTPUT_DIR = os.path.join(ROOT, "Sources", "GarminFIT", "Profile", "Generated")

MAIN = "{http://schemas.openxmlformats.org/spreadsheetml/2006/main}"
RELS = "{http://schemas.openxmlformats.org/package/2006/relationships}"
DOC_RELS = "{http://schemas.openxmlformats.org/officeDocument/2006/relationships}"

BASE_TYPES = {
    "enum", "sint8", "uint8", "sint16", "uint16", "sint32", "uint32", "string", "float32", "float64",
    "uint8z", "uint16z", "uint32z", "byte", "sint64", "uint64", "uint64z",
}
BASE_CASES = {"enum": "enumeration"}
NUMERIC_TYPES = {
    "message_index", "attitude_validity", "auto_activity_detect", "left_right_balance", "left_right_balance_100",
    "user_local_id", "workout_hr", "workout_power",
}


def column_index(reference):
    letters = re.match(r"[A-Z]+", reference).group(0)
    index = 0
    for letter in letters:
        index = index * 26 + (ord(letter) - ord("A") + 1)
    return index - 1


def text_of(element):
    if element.tag == MAIN + "rPh":
        return ""
    if element.tag == MAIN + "t":
        return element.text or ""
    return "".join(text_of(child) for child in element)


def read_workbook(path):
    archive = zipfile.ZipFile(path)
    names = set(archive.namelist())
    shared = []
    if "xl/sharedStrings.xml" in names:
        root = ET.fromstring(archive.read("xl/sharedStrings.xml"))
        for item in root.findall(MAIN + "si"):
            shared.append(text_of(item))
    workbook = ET.fromstring(archive.read("xl/workbook.xml"))
    relations = ET.fromstring(archive.read("xl/_rels/workbook.xml.rels"))
    targets = {rel.get("Id"): rel.get("Target") for rel in relations.findall(RELS + "Relationship")}
    sheets = {}
    for sheet in workbook.find(MAIN + "sheets"):
        target = targets[sheet.get(DOC_RELS + "id")]
        member = target.lstrip("/") if target.startswith("/") else "xl/" + target
        root = ET.fromstring(archive.read(member))
        rows = []
        for row in root.iter(MAIN + "row"):
            cells = {}
            for cell in row.findall(MAIN + "c"):
                kind = cell.get("t")
                value = cell.find(MAIN + "v")
                if kind == "s" and value is not None:
                    text = shared[int(value.text)]
                elif kind == "inlineStr":
                    inline = cell.find(MAIN + "is")
                    text = text_of(inline) if inline is not None else ""
                else:
                    text = value.text if value is not None and value.text is not None else ""
                cells[column_index(cell.get("r"))] = text.strip()
            width = max(cells) + 1 if cells else 0
            rows.append([cells.get(index, "") for index in range(width)])
        sheets[sheet.get("name")] = rows
    return sheets


def table(rows, required):
    for position, row in enumerate(rows):
        header = [cell.strip() for cell in row]
        if all(name in header for name in required):
            columns = {name: header.index(name) for name in header if name}
            body = rows[position + 1:]
            return columns, body
    sys.exit("Could not find the columns " + ", ".join(required))


def cell(row, columns, name):
    index = columns.get(name)
    if index is None or index >= len(row):
        return ""
    return row[index].strip()


def split(value):
    return [part.strip() for part in re.split(r"[,\n]", value) if part.strip()]


def parse_int(value):
    value = value.strip()
    if value.lower().startswith("0x"):
        return int(value, 16)
    return int(float(value))


def parse_number(value):
    number = float(value)
    return int(number) if number.is_integer() else number


def read_types(rows):
    columns, body = table(rows, ["Type Name", "Base Type", "Value Name", "Value"])
    types = {}
    order = []
    current = None
    for row in body:
        name = cell(row, columns, "Type Name")
        if name:
            current = {"name": name, "base": cell(row, columns, "Base Type"), "values": []}
            types[name] = current
            order.append(name)
            continue
        value_name = cell(row, columns, "Value Name")
        value = cell(row, columns, "Value")
        if current is not None and value_name and value:
            try:
                current["values"].append((value_name, parse_int(value)))
            except ValueError:
                print("Skipping %s.%s = %r" % (current["name"], value_name, value), file=sys.stderr)
    return types, order


def read_messages(rows):
    names = ["Message Name", "Field Def #", "Field Name", "Field Type", "Array", "Components", "Scale", "Offset", "Units", "Bits", "Accumulate", "Ref Field Name", "Ref Field Value"]
    columns, body = table(rows, ["Message Name", "Field Def #", "Field Name", "Field Type"])
    messages = []
    current = None
    last = None
    for row in body:
        name = cell(row, columns, "Message Name")
        if name:
            if re.fullmatch(r"[a-z0-9_]+", name):
                current = {"name": name, "fields": []}
                messages.append(current)
            else:
                current = None
            last = None
            continue
        if current is None:
            continue
        field_name = cell(row, columns, "Field Name")
        if not field_name:
            continue
        entry = {
            "name": field_name,
            "type": cell(row, columns, "Field Type"),
            "array": bool(cell(row, columns, "Array")),
            "components": split(cell(row, columns, "Components")),
            "scale": split(cell(row, columns, "Scale")),
            "offset": split(cell(row, columns, "Offset")),
            "units": split(cell(row, columns, "Units")),
            "bits": split(cell(row, columns, "Bits")),
            "accumulate": split(cell(row, columns, "Accumulate")),
            "ref_names": split(cell(row, columns, "Ref Field Name")),
            "ref_values": split(cell(row, columns, "Ref Field Value")),
            "subfields": [],
        }
        number = cell(row, columns, "Field Def #")
        if number:
            entry["number"] = parse_int(number)
            current["fields"].append(entry)
            last = entry
        elif last is not None:
            last["subfields"].append(entry)
    return messages


def swift_string(value):
    return '"' + value.replace("\\", "\\\\").replace('"', '\\"') + '"'


def swift_number(value):
    if isinstance(value, float):
        return repr(value)
    return str(value)


def identifier(prefix, name):
    return prefix + re.sub(r"[^A-Za-z0-9_]", "_", name)


def value_type(type_name, types):
    if type_name in BASE_TYPES:
        return ".base(.%s)" % BASE_CASES.get(type_name, type_name)
    if type_name == "bool":
        return ".bool"
    if type_name == "date_time":
        return ".dateTime"
    if type_name == "local_date_time":
        return ".localDateTime"
    info = types.get(type_name)
    if info is None:
        print("Unknown field type %r, using byte" % type_name, file=sys.stderr)
        return ".base(.byte)"
    if info["values"] and type_name not in NUMERIC_TYPES and not info["base"].endswith("z"):
        return ".enumeration(FITGarminTypes.%s)" % identifier("t_", type_name)
    return value_type(info["base"], types)


def own_scaling(entry):
    single = len(entry["components"]) <= 1
    scale = parse_number(entry["scale"][0]) if single and entry["scale"] else 1
    offset = parse_number(entry["offset"][0]) if single and entry["offset"] else 0
    units = entry["units"][0] if single and entry["units"] else None
    return scale, offset, units


def scaling_arguments(scale, offset, units):
    parts = []
    if scale != 1:
        parts.append("scale: " + swift_number(scale))
    if offset != 0:
        parts.append("offset: " + swift_number(offset))
    if units:
        parts.append("units: " + swift_string(units))
    return parts


def components_code(entry, fields_by_name, message_name):
    items = []
    for index, name in enumerate(entry["components"]):
        target = fields_by_name.get(name)
        if target is None:
            print("Unknown component %s.%s" % (message_name, name), file=sys.stderr)
            continue
        def pick(key, default):
            values = entry[key]
            if index < len(values):
                return values[index]
            return default
        bits = parse_int(pick("bits", "0"))
        scale = parse_number(pick("scale", "1"))
        offset = parse_number(pick("offset", "0"))
        units = pick("units", "")
        accumulate = pick("accumulate", "0") not in ("0", "", "false", "False")
        parts = ["%d" % target["number"], "bits: %d" % bits]
        parts += scaling_arguments(scale, offset, units)
        if accumulate:
            parts.append("accumulate: true")
        items.append("FITProfile.Component(" + ", ".join(parts) + ")")
    return items


def reference_code(entry, fields_by_name, types, message_name):
    items = []
    for name, value in zip(entry["ref_names"], entry["ref_values"]):
        target = fields_by_name.get(name)
        if target is None:
            print("Unknown reference field %s.%s" % (message_name, name), file=sys.stderr)
            continue
        info = types.get(target["type"])
        number = None
        if info is not None:
            number = dict(info["values"]).get(value)
        if number is None:
            try:
                number = parse_int(value)
            except ValueError:
                print("Unknown reference value %s.%s = %s" % (message_name, name, value), file=sys.stderr)
                continue
        items.append("FITProfile.Reference(%d, %d)" % (target["number"], number))
    return items


def field_code(entry, fields_by_name, types, message_name, indent):
    scale, offset, units = own_scaling(entry)
    parts = ["%d" % entry["number"], swift_string(entry["name"]), value_type(entry["type"], types)]
    if entry["array"]:
        parts.append("array: true")
    parts += scaling_arguments(scale, offset, units)
    components = components_code(entry, fields_by_name, message_name)
    if components:
        parts.append("components: [" + ", ".join(components) + "]")
    subfields = []
    for subfield in entry["subfields"]:
        sub_scale, sub_offset, sub_units = own_scaling(subfield)
        sub_parts = [swift_string(subfield["name"]), value_type(subfield["type"], types)]
        sub_parts += scaling_arguments(sub_scale, sub_offset, sub_units)
        sub_components = components_code(subfield, fields_by_name, message_name)
        if sub_components:
            sub_parts.append("components: [" + ", ".join(sub_components) + "]")
        references = reference_code(subfield, fields_by_name, types, message_name)
        if not references:
            continue
        sub_parts.append("references: [" + ", ".join(references) + "]")
        subfields.append(indent + "    FITProfile.Subfield(" + ", ".join(sub_parts) + "),")
    if subfields:
        return indent + "FITProfile.Field(" + ", ".join(parts) + ", subfields: [\n" + "\n".join(subfields) + "\n" + indent + "]),"
    return indent + "FITProfile.Field(" + ", ".join(parts) + "),"


def generate(profile_path, version):
    sheets = read_workbook(profile_path)
    type_rows = next((rows for name, rows in sheets.items() if name.strip().lower() == "types"), None)
    message_rows = next((rows for name, rows in sheets.items() if name.strip().lower() == "messages"), None)
    if type_rows is None or message_rows is None:
        sys.exit("Profile.xlsx needs a Types and a Messages sheet, found: " + ", ".join(sheets))
    types, type_order = read_types(type_rows)
    messages = read_messages(message_rows)
    numbers = dict(types["mesg_num"]["values"])

    used_types = set()

    def collect(entry):
        if entry["type"] in types and types[entry["type"]]["values"] and entry["type"] not in ("date_time", "local_date_time", "bool"):
            used_types.add(entry["type"])

    for message in messages:
        for field in message["fields"]:
            collect(field)
            for subfield in field["subfields"]:
                collect(subfield)

    lines = ["import Foundation", "", "extension FITProfile {"]
    lines.append("    public static let garmin = FITProfile(version: %s, lookup: FITGarminMessages.message, enumLookup: FITGarminTypes.table)" % swift_string(version))
    lines.append("}")
    lines.append("")
    lines.append("enum FITGarminMessages {")
    lines.append("    static func message(_ number: UInt16) -> FITProfile.Message? {")
    lines.append("        switch number {")
    emitted = []
    for message in messages:
        number = numbers.get(message["name"])
        if number is None:
            print("No message number for %s" % message["name"], file=sys.stderr)
            continue
        emitted.append((number, message))
        lines.append("        case %d: return %s" % (number, identifier("m_", message["name"])))
    lines.append("        default: return nil")
    lines.append("        }")
    lines.append("    }")
    for number, message in emitted:
        fields_by_name = {field["name"]: field for field in message["fields"]}
        lines.append("")
        lines.append("    static let %s = FITProfile.Message(%d, %s, [" % (identifier("m_", message["name"]), number, swift_string(message["name"])))
        for field in message["fields"]:
            lines.append(field_code(field, fields_by_name, types, message["name"], "        "))
        lines.append("    ])")
    lines.append("}")
    messages_source = "\n".join(lines) + "\n"

    lines = ["import Foundation", "", "enum FITGarminTypes {"]
    lines.append("    static func table(_ name: String) -> FITProfile.EnumTable? {")
    lines.append("        switch name {")
    for name in type_order:
        if types[name]["values"]:
            lines.append("        case %s: return %s" % (swift_string(name), identifier("t_", name)))
    lines.append("        default: return nil")
    lines.append("        }")
    lines.append("    }")
    for name in type_order:
        values = types[name]["values"]
        if not values:
            continue
        lines.append("")
        lines.append("    static let %s = FITProfile.EnumTable(%s, [" % (identifier("t_", name), swift_string(name)))
        seen = set()
        for value_name, value in values:
            if value in seen:
                continue
            seen.add(value)
            lines.append("        %d: %s," % (value, swift_string(value_name)))
        lines.append("    ])")
    lines.append("}")
    types_source = "\n".join(lines) + "\n"
    return messages_source, types_source, len(emitted), sum(1 for name in type_order if types[name]["values"])


def main():
    parser = argparse.ArgumentParser(description="Generate the GarminFIT profile from Garmin's Profile.xlsx")
    parser.add_argument("profile", nargs="?", default=DEFAULT_PROFILE)
    parser.add_argument("--version", required=True, help="FIT SDK profile version, e.g. 21.171")
    parser.add_argument("--output", default=OUTPUT_DIR, help="Folder for the generated Swift files")
    arguments = parser.parse_args()
    if not os.path.exists(arguments.profile):
        sys.exit("Profile.xlsx not found at %s. Download the FIT SDK from https://developer.garmin.com/fit/download/" % arguments.profile)
    messages_source, types_source, message_count, type_count = generate(arguments.profile, arguments.version)
    os.makedirs(arguments.output, exist_ok=True)
    with open(os.path.join(arguments.output, "FITGarminMessages.swift"), "w") as handle:
        handle.write(messages_source)
    with open(os.path.join(arguments.output, "FITGarminTypes.swift"), "w") as handle:
        handle.write(types_source)
    print("Generated %d messages and %d types" % (message_count, type_count))


if __name__ == "__main__":
    main()
