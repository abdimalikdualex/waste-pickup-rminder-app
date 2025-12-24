import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/notification_controller.dart';

class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<NotificationController>(context);
    return Scaffold(appBar: AppBar(title: const Text('Notification Settings')), body: SwitchListTile(value: ctrl.enabled, onChanged: ctrl.toggle, title: const Text('Enable reminders')));
  }
}
