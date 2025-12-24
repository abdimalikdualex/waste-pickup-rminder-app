import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_theme.dart';
import 'config/routes.dart';
import 'controllers/reminder_controller.dart';
import 'notifications/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().init();
  runApp(const WastePickupApp());
}

class WastePickupApp extends StatelessWidget {
  const WastePickupApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ReminderController()),
      ],
      child: MaterialApp(
        title: 'Waste Pickup Reminder',
        theme: AppTheme.lightTheme,
        initialRoute: Routes.home,
        onGenerateRoute: Routes.onGenerate,
      ),
    );
  }
}
