paths = [
    'C:/Projects/FieldTrack/lib/features/employee/widgets/check_in_hero_card.dart',
    'C:/Projects/FieldTrack/lib/features/supervisor/screens/site_list_screen.dart'
]
for path in paths:
    with open(path, 'r', encoding='utf-8') as file:
        content = file.read()
    if 'flutter_riverpod' not in content:
        content = "import 'package:flutter_riverpod/flutter_riverpod.dart';\n" + content
        with open(path, 'w', encoding='utf-8') as file:
            file.write(content)
