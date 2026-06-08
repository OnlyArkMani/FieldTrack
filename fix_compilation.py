import os, re

# Fix supervisor_map_screen.dart
path = 'C:/Projects/FieldTrack/lib/features/supervisor/screens/supervisor_map_screen.dart'
with open(path, 'r', encoding='utf-8') as f:
    content = f.read()
content = re.sub(r"import '.*/mock_data\.dart';\n", '', content)
with open(path, 'w', encoding='utf-8') as f:
    f.write(content)

# Fix supervisor_reports_screen.dart
path = 'C:/Projects/FieldTrack/lib/features/supervisor/screens/supervisor_reports_screen.dart'
with open(path, 'r', encoding='utf-8') as f:
    content = f.read()
content = content.replace('([]).toStringAsFixed', '(0.0).toStringAsFixed')
with open(path, 'w', encoding='utf-8') as f:
    f.write(content)

print('Fixed compilation errors')
