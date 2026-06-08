import os
import re

base = 'C:/Projects/FieldTrack/lib/'

# 1. Endpoint Fixes: Remove leading slash and /api/v1 from all RemoteDataSources
data_sources = [
    'features/auth/providers/auth_remote_data_source.dart',
    'features/employee/providers/attendance_remote_data_source.dart',
    'features/employee/providers/employee_remote_data_source.dart',
    'features/notification/providers/notification_remote_data_source.dart',
    'features/tracking/data/datasources/tracking_remote_data_source.dart',
]

for ds in data_sources:
    path = os.path.join(base, ds)
    if not os.path.exists(path): continue
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Replace any string starting with '/api/v1/' to '/'
    content = content.replace("'/api/v1/", "'/")
    # Remove leading slash for paths that start with '/'
    content = re.sub(r"'/(?P<path>[a-zA-Z0-9_-]+)", r"'\g<path>", content)
    
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)

# 2. Employee Session Notifier removal
provider_path = os.path.join(base, 'features/employee/providers/employee_providers.dart')
if os.path.exists(provider_path):
    with open(provider_path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    content = re.sub(r'class EmployeeSessionState .*?// ─── Providers ────────────────────────────────────────────────────────────────', '// ─── Providers ────────────────────────────────────────────────────────────────', content, flags=re.DOTALL)
    content = re.sub(r'final employeeSessionProvider =.*?;\n', '', content, flags=re.DOTALL)
    
    with open(provider_path, 'w', encoding='utf-8') as f:
        f.write(content)

# 3. Geolocator & check-in GPS hooks in EmployeeHomeScreen
home_path = os.path.join(base, 'features/employee/screens/employee_home_screen.dart')
if os.path.exists(home_path):
    with open(home_path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    if "package:geolocator/geolocator.dart" not in content:
        content = content.replace("import '../providers/attendance_provider.dart';", "import '../providers/attendance_provider.dart';\nimport 'package:geolocator/geolocator.dart';")
    
    gps_logic = """
                        onCheckIn: () async {
                          setState(() => _isLoadingCheckIn = true);
                          try {
                            final pos = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
                            await ref.read(attendanceProvider.notifier).checkIn(lat: pos.latitude, lng: pos.longitude);
                          } catch(e) {
                            await ref.read(attendanceProvider.notifier).checkIn(lat: 0.0, lng: 0.0);
                          }
                          setState(() => _isLoadingCheckIn = false);
                        },
                        onCheckOut: () async {
                          setState(() => _isLoadingCheckIn = true);
                          try {
                            final pos = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
                            await ref.read(attendanceProvider.notifier).checkOut(lat: pos.latitude, lng: pos.longitude);
                          } catch(e) {
                            await ref.read(attendanceProvider.notifier).checkOut(lat: 0.0, lng: 0.0);
                          }
                          setState(() => _isLoadingCheckIn = false);
                        },
"""
    # Using regex to replace the onCheckIn and onCheckOut block accurately
    content = re.sub(r'onCheckIn: \(\) async \{.*onCheckOut: \(\) async \{.*?\},', gps_logic.strip() + ',', content, flags=re.DOTALL)
    
    with open(home_path, 'w', encoding='utf-8') as f:
        f.write(content)

print('Success')
