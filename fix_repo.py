import os
path = 'C:/Projects/FieldTrack/lib/features/tracking/domain/repositories/tracking_repository.dart'
if os.path.exists(path):
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    content = content.replace("import '../data/datasources/", "import '../../data/datasources/")
    content = content.replace("import '../data/models/", "import '../../data/models/")
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)
print('Fixed tracking_repository imports')
