import re
from collections import defaultdict

with open(r'C:\Users\arkma\.gemini\antigravity\brain\bf83c3cb-445b-4fa5-bc07-f0668b452e5e\.system_generated\tasks\task-2710.log', 'r', encoding='utf-8') as f:
    lines = f.readlines()

errors = []
start = False
for line in lines:
    line = line.strip()
    if 'Analyzing FieldTrack...' in line:
        start = True
        continue
    if not start:
        continue
    
    if line.startswith('error - ') or line.startswith('warning - '):
        parts = line.split(' - ')
        if len(parts) >= 4:
            err_code = parts[-1].strip()
            file_loc = parts[-2].strip()
            msg = ' - '.join(parts[1:-2]).strip()
            file_path = file_loc.split(':')[0]
            errors.append((msg, file_path, err_code))

categories = {
    'Type mismatch': [],
    'Missing method': [],
    'Missing import': [],
    'Missing provider': [],
    'Widget hierarchy': [],
    'Build runner/generated code': [],
    'Other': []
}

unique_map = {}

for msg, file_path, err_code in errors:
    root = msg
    category = 'Other'
    
    if err_code in ['undefined_method', 'undefined_getter', 'undefined_identifier']:
        category = 'Missing method'
        if 'Provider' in msg or 'provider' in msg.lower():
            category = 'Missing provider'
        m = re.search(r'The (method|getter) \'([^\']+)\'', msg)
        if m:
            root = f"Missing {m.group(1)}: {m.group(2)}"
        elif err_code == 'undefined_identifier':
            m = re.search(r"Undefined name '([^']+)'", msg)
            if m:
                root = f"Missing identifier: {m.group(1)}"
    elif err_code == 'uri_does_not_exist':
        category = 'Missing import'
        m = re.search(r"Target of URI doesn't exist: '([^']+)'", msg)
        if m:
            root = f"Missing import: {m.group(1)}"
    elif err_code in ['invalid_override', 'extends_non_class', 'undefined_super_member', 'invalid_implementation_override', 'non_abstract_class_inherits_abstract_member', 'mixin_with_non_class_superclass', 'mixin_application_not_implemented_interface', 'abstract_super_member_reference', 'undefined_class']:
        category = 'Widget hierarchy'
        if err_code == 'invalid_override':
            root = "Widget hierarchy / Invalid override: " + msg.split("isn't a valid override")[0].strip()
        elif err_code == 'undefined_class':
            m = re.search(r"Undefined class '([^']+)'", msg)
            if m:
                root = f"Undefined class: {m.group(1)}"
    elif err_code in ['argument_type_not_assignable', 'return_of_invalid_type_from_closure', 'return_of_invalid_type', 'invalid_assignment']:
        category = 'Type mismatch'
        root = f"Type mismatch ({err_code}): " + msg.split(" Try ")[0].strip()
    
    key = (category, root)
    if key not in unique_map:
        unique_map[key] = {'count': 0, 'files': set()}
    unique_map[key]['count'] += 1
    filename = file_path.split(r'\\')[-1].split('/')[-1]
    unique_map[key]['files'].add(filename)

sorted_keys = sorted(unique_map.keys(), key=lambda k: unique_map[k]['count'], reverse=True)

for category, root in sorted_keys[:30]:
    data = unique_map[(category, root)]
    files_str = ', '.join(list(data['files'])[:3])
    if len(data['files']) > 3:
        files_str += '...'
    print(f"Root Cause: {root}")
    print(f"Category: {category}")
    print(f"Affected Files: {files_str}")
    print(f"Error Count: {data['count']}")
    print("-" * 40)
