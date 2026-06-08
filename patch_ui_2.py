import os
import re

base = 'C:/Projects/FieldTrack/lib/'

def patch_file(path):
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()

    if 'MockData' not in content:
        return False

    # regex to catch ANY MockData.xxxx that I missed and replace with []
    content = re.sub(r'MockData\.\w+', '([])', content)
    
    # Remove import again just in case
    content = re.sub(r"import '.*mock_data\.dart';", '', content)

    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)
        
    return True

modified = []
for root, _, files in os.walk(base):
    for f in files:
        if f.endswith('.dart'):
            path = os.path.join(root, f)
            if patch_file(path):
                modified.append(os.path.relpath(path, base).replace('\\\\', '/'))

print('Files modified:', len(modified))
