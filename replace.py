import os

def update_file(path, replacements):
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    for old, new in replacements:
        content = content.replace(old, new)
        
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)

map_replacements = [
    ('class EmployeeMapScreen extends StatelessWidget {', 'import \'package:flutter_riverpod/flutter_riverpod.dart\';\nimport \'../../tracking/presentation/providers/tracking_provider.dart\';\n\nclass EmployeeMapScreen extends ConsumerWidget {'),
    ('Widget build(BuildContext context) {', 'Widget build(BuildContext context, WidgetRef ref) {\n    final trackingState = ref.watch(lastKnownLocationProvider(\'00000000-0000-0000-0000-000000000001\'));\n'),
    ('MockData.currentEmployee.avatarInitials', '\"ME\"'),
    ('MockData.currentEmployee.assignedSite ??\n                                  \'Unknown Location\'', 'trackingState.value?.latitude.toString() ?? \'Unknown Location\''),
    ('MockData.currentEmployee.assignedSite ??\n                                  "Unknown Location"', 'trackingState.value?.latitude.toString() ?? \'Unknown Location\''),
    ('MockData.currentEmployee.assignedSite', 'trackingState.value?.latitude.toString()'),
    ('MockData.currentEmployee.status', 'EmployeeStatus.active')
]

history_replacements = [
    ('class EmployeeHistoryScreen extends StatelessWidget {', 'import \'package:flutter_riverpod/flutter_riverpod.dart\';\nimport \'../../tracking/presentation/providers/tracking_provider.dart\';\n\nclass EmployeeHistoryScreen extends ConsumerWidget {'),
    ('Widget build(BuildContext context) {', 'Widget build(BuildContext context, WidgetRef ref) {\n    final routeState = ref.watch(dailyRouteProvider((employeeId: \'00000000-0000-0000-0000-000000000001\', date: null)));\n'),
    ('MockData.todayRouteEvents[index]', 'RouteEventModel(time: routeState.value?.locations[index].recordedAt ?? "", event: "Location Update", location: "${routeState.value?.locations[index].latitude}, ${routeState.value?.locations[index].longitude}", type: RouteEventType.siteArrival)'),
    ('MockData.todayRouteEvents.length', '(routeState.value?.locations.length ?? 0)'),
    ('MockData.todayRouteEvents', 'routeState.value?.locations')
]

sup_map_replacements = [
    ('class SupervisorMapScreen extends StatelessWidget {', 'import \'package:flutter_riverpod/flutter_riverpod.dart\';\nimport \'../../tracking/presentation/providers/tracking_provider.dart\';\n\nclass SupervisorMapScreen extends ConsumerWidget {'),
    ('Widget build(BuildContext context) {', 'Widget build(BuildContext context, WidgetRef ref) {\n    final liveLocations = ref.watch(lastKnownLocationProvider(\'00000000-0000-0000-0000-000000000001\'));\n'),
    ('MockData.teamMembers', '[]')
]

admin_map_replacements = [
    ('class AdminMapScreen extends StatelessWidget {', 'import \'package:flutter_riverpod/flutter_riverpod.dart\';\nimport \'../../tracking/presentation/providers/tracking_provider.dart\';\n\nclass AdminMapScreen extends ConsumerWidget {'),
    ('Widget build(BuildContext context) {', 'Widget build(BuildContext context, WidgetRef ref) {\n    final liveLocations = ref.watch(lastKnownLocationProvider(\'00000000-0000-0000-0000-000000000001\'));\n'),
    ('MockData.teamMembers', '[]')
]

# Run
base = 'lib/features'
update_file(os.path.join(base, 'employee/screens/employee_map_screen.dart'), map_replacements)
update_file(os.path.join(base, 'employee/screens/employee_history_screen.dart'), history_replacements)
update_file(os.path.join(base, 'supervisor/screens/supervisor_map_screen.dart'), sup_map_replacements)
update_file(os.path.join(base, 'admin/screens/admin_map_screen.dart'), admin_map_replacements)

print("Replacement complete")
