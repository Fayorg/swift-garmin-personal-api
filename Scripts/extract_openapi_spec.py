import sys, json
src = open(sys.argv[1], encoding='utf-8').read()
i = src.find('{"openapi":"3.0.1"')
assert src[i-13:i] == "JSON.parse('\"" [1:] or src[i-12:i] == "JSON.parse('", repr(src[i-20:i])
j = i; esc = False
while True:
    c = src[j]
    if esc: esc = False
    elif c == '\\': esc = True
    elif c == "'": break
    j += 1
lit = src[i:j]
text = lit.encode('latin-1', 'backslashreplace').decode('unicode_escape')
spec = json.loads(text)
json.dump(spec, open(sys.argv[2], 'w'), indent=2, ensure_ascii=False)
print("paths:", len(spec.get("paths", {})), "schemas:", len(spec.get("components", {}).get("schemas", {})))
