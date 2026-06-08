import os
import re

base = 'C:/Projects/FieldTrack/lib/'

def patch_file(path):
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()

    if 'MockData' not in content:
        return False

    # 1. Imports
    if "import 'package:flutter_riverpod/flutter_riverpod.dart';" not in content:
        content = "import 'package:flutter_riverpod/flutter_riverpod.dart';\n" + content
        
    content = content.replace("import '../../../shared/models/mock_data.dart';", "")
    content = content.replace("import '../../../../shared/models/mock_data.dart';", "")
    content = content.replace("import 'package:fieldtrack/shared/models/mock_data.dart';", "")
    content = content.replace("import '../../shared/models/mock_data.dart';", "")

    # 3. ConsumerWidget conversion
    content = re.sub(r'class\s+(\w+)\s+extends\s+StatelessWidget', r'class \1 extends ConsumerWidget', content)
    content = re.sub(r'Widget\s+build\(BuildContext\s+context\)', r'Widget build(BuildContext context, WidgetRef ref)', content)

    # 4. MockData Replacements
    replacements = {
        'MockData.teamMembers': "(ref.watch(teamMembersProvider('default-team')).valueOrNull ?? [])",
        'MockData.currentEmployee': "(ref.watch(employeeDetailsProvider('current')).valueOrNull ?? const EmployeeModel(id: '', name: '', role: '', team: '', avatarInitials: '', avatarColor: Color(0), status: EmployeeStatus.offline, lastSeen: '', attendancePercent: 0, hoursToday: 0, tasksCompleted: 0, checkInTime: '', isCheckedIn: false, batteryPercent: 0, gpsEnabled: false))",
        'MockData.complianceSnapshot': "(ref.watch(complianceSnapshotProvider).valueOrNull ?? const ComplianceSnapshot(overallRate: 0, insideSite: 0, outsideSite: 0, gpsDisabled: 0, lowBattery: 0, noCheckIn: 0, violationsToday: 0, violationsThisWeek: 0, resolvedToday: 0))",
        'MockData.complianceTrend': "([])",
        'MockData.complianceViolations': "(ref.watch(complianceViolationsProvider).valueOrNull ?? [])",
        'MockData.geofences': "(ref.watch(geofencesProvider).valueOrNull ?? [])",
        'MockData.sites': "([])",
        'MockData.tasks': "([])",
        'MockData.alerts': "([])",
        'MockData.routeEvents': "([])",
        'MockData.attendanceHistory': "([])"
    }
    
    for k, v in replacements.items():
        content = content.replace(k, v)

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
for f in modified:
    print(f)
