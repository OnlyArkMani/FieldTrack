import os

path = 'C:/Projects/FieldTrack/lib/features/tracking/presentation/providers/tracking_provider.dart'
if os.path.exists(path):
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    content = content.replace("import '../data/datasources", "import '../../data/datasources")
    content = content.replace("import '../domain/repositories", "import '../../domain/repositories")
    content = content.replace("import '../data/models", "import '../../data/models")
    
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)

path2 = 'C:/Projects/FieldTrack/lib/shared/widgets/notification_card.dart'
if os.path.exists(path2):
    with open(path2, 'r', encoding='utf-8') as f:
        content = f.read()
    
    if 'employee_model.dart' not in content:
        content = "import '../models/employee_model.dart';\n" + content
    
    with open(path2, 'w', encoding='utf-8') as f:
        f.write(content)

print('Imports fixed.')
