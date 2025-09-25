import 'package:flutter/material.dart';
import 'package:device_apps/device_apps.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

void main() {
  runApp(const NotificationForwarderApp());
}

class NotificationForwarderApp extends StatelessWidget {
  const NotificationForwarderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notification Forwarder',
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  void initState() {
    super.initState();
    _loadServices();
  }

  Future<void> _loadServices() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('forwardingServices') ?? [];
    setState(() {
      forwardingServices = list.map((e) {
        final map = jsonDecode(e) as Map<String, dynamic>;
        return _ForwardingService.fromJson(map);
      }).toList();
    });
  }

  Future<void> _saveServices() async {
    final prefs = await SharedPreferences.getInstance();
    final list = forwardingServices.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList('forwardingServices', list);
  }
  // Placeholder for notification forwarding services with enabled/disabled state
  List<_ForwardingService> forwardingServices = [
    _ForwardingService('WhatsApp', 'com.whatsapp', true),
    _ForwardingService('Telegram', 'org.telegram.messenger', false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notification Forwarder')),
      body: Column(
        children: [
          Expanded(
            child: forwardingServices.isEmpty
                ? const Center(child: Text('No forwarding services yet.'))
                : ListView.builder(
                    itemCount: forwardingServices.length,
                    itemBuilder: (context, index) {
                      final service = forwardingServices[index];
                      return ListTile(
                        title: Text(service.appName),
                        subtitle: Text(service.packageName),
                        trailing: Switch(
                          value: service.enabled,
                          onChanged: (val) async {
                            setState(() {
                              service.enabled = val;
                            });
                            await _saveServices();
                          },
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final selected = await Navigator.push<_ForwardingService>(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NotificationAppSelector(),
                    ),
                  );
                  if (selected != null) {
                    setState(() {
                      forwardingServices.add(selected);
                    });
                    await _saveServices();
                  }
                },
                child: const Text('Create'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ForwardingService {
  String appName;
  String packageName;
  bool enabled;
  _ForwardingService(this.appName, this.packageName, this.enabled);

  Map<String, dynamic> toJson() => {
    'appName': appName,
    'packageName': packageName,
    'enabled': enabled,
  };

  static _ForwardingService fromJson(Map<String, dynamic> json) {
    return _ForwardingService(
      json['appName'] as String,
      json['packageName'] as String,
      json['enabled'] as bool,
    );
  }
}

class NotificationAppSelector extends StatefulWidget {
  const NotificationAppSelector({super.key});

  @override
  State<NotificationAppSelector> createState() =>
      _NotificationAppSelectorState();
}

class _NotificationAppSelectorState extends State<NotificationAppSelector> {
  List<Application> allowedApps = [];
  List<Application> filteredApps = [];
  bool loading = true;
  String searchText = '';

  // static const platform = MethodChannel('notification_forwarder/permissions');

  @override
  void initState() {
    super.initState();
    _loadApps();
  }

  Future<void> _loadApps() async {
    List<Application> apps = await DeviceApps.getInstalledApplications(
      includeSystemApps: true,
      includeAppIcons: true,
    );
    apps.sort(
      (a, b) => a.appName.toLowerCase().compareTo(b.appName.toLowerCase()),
    );
    setState(() {
      allowedApps = apps;
      filteredApps = apps;
      loading = false;
    });
  }

  void _onAppSelected(Application app) {
    // Pass selected app back to main screen
    final forwardingService = _ForwardingService(
      app.appName,
      app.packageName,
      true,
    );
    Navigator.pop(context, forwardingService);
  }

  void _onSearchChanged(String value) {
    setState(() {
      searchText = value;
      filteredApps = allowedApps.where((app) {
        final name = app.appName.toLowerCase();
        final pkg = app.packageName.toLowerCase();
        final query = value.toLowerCase();
        return name.contains(query) || pkg.contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select App for Notifications')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    decoration: const InputDecoration(
                      labelText: 'Search',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: _onSearchChanged,
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: filteredApps.length,
                    itemBuilder: (context, index) {
                      final app = filteredApps[index];
                      return ListTile(
                        leading: app is ApplicationWithIcon
                            ? Image.memory(app.icon, width: 40, height: 40)
                            : null,
                        title: Text(app.appName),
                        subtitle: Text(app.packageName),
                        onTap: () => _onAppSelected(app),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
