import os

base = 'C:/Projects/FieldTrack/lib/features/supervisor/screens/'

for root, _, files in os.walk(base):
    for f in files:
        if f.endswith('.dart'):
            path = os.path.join(root, f)
            with open(path, 'r', encoding='utf-8') as file:
                content = file.read()
            
            content = content.replace("import '../presentation/providers/supervisor_provider.dart';", "import '../presentation/providers/missing_providers.dart';")
            content = content.replace("import '../presentation/providers/geofence/geofence_provider.dart';", "import '../presentation/providers/missing_providers.dart';")
            content = content.replace("import '../presentation/providers/compliance/compliance_provider.dart';", "import '../presentation/providers/missing_providers.dart';")
            content = content.replace("import '../../../../features/supervisor/presentation/providers/supervisor_provider.dart';", "import '../../../../features/supervisor/presentation/providers/missing_providers.dart';")
            content = content.replace("import '../../../../features/supervisor/presentation/providers/geofence/geofence_provider.dart';", "import '../../../../features/supervisor/presentation/providers/missing_providers.dart';")
            content = content.replace("import '../../../../features/supervisor/presentation/providers/compliance/compliance_provider.dart';", "import '../../../../features/supervisor/presentation/providers/missing_providers.dart';")
            
            with open(path, 'w', encoding='utf-8') as file:
                file.write(content)
print('Fixed imports')
