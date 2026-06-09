import os

path = 'C:/Projects/FieldTrack/lib/features/admin/domain/repositories/report_repository.dart'
with open(path, 'r', encoding='utf-8') as f:
    content = f.read()

content = content.replace("import '../data/datasources/report_remote_data_source.dart';", "import '../../data/datasources/report_remote_data_source.dart';")
content = content.replace("import '../data/models/report_dto.dart';", "import '../../data/models/report_dto.dart';")

with open(path, 'w', encoding='utf-8') as f:
    f.write(content)
