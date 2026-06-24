import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class WearablesScreen extends StatefulWidget {
  const WearablesScreen({super.key});

  @override
  State<WearablesScreen> createState() => _WearablesScreenState();
}

class _WearablesScreenState extends State<WearablesScreen> {
  final Map<String, bool> _connected = {
    'Garmin': true,
    'Fitbit': false,
    'Apple Health': false,
    'Oura Ring': false,
    'WHOOP': false,
  };

  void _toggle(String device, bool val) {
    setState(() => _connected[device] = val);
    if (val) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Connected to $device successfully.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Connected Wearables'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Sync your fitness data automatically by connecting your wearable accounts. '
            'Peak Form uses this data to customize your recovery and readiness scores.',
            style: TextStyle(color: AppColors.slate, fontSize: 14, height: 1.4),
          ),
          const SizedBox(height: 24),
          ..._connected.keys.map((device) {
            final isConn = _connected[device]!;
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isConn ? AppColors.accentLight : AppColors.lightGrey,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.watch, color: isConn ? AppColors.accent : AppColors.slate),
                ),
                title: Text(device, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                subtitle: Text(isConn ? 'Connected' : 'Not connected', style: TextStyle(color: isConn ? AppColors.green : AppColors.slate, fontSize: 13)),
                trailing: Switch(
                  value: isConn,
                  activeThumbColor: AppColors.accent,
                  onChanged: (v) => _toggle(device, v),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
