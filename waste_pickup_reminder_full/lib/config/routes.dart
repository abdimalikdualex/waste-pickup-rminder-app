import 'package:flutter/material.dart';
import '../screens/home/home_screen.dart';
import '../screens/reminders/add_reminder_screen.dart';
import '../screens/reminders/edit_reminder_screen.dart';
import '../screens/reminders/reminder_details_screen.dart';

class Routes {
  static const String home = '/';
  static const String addReminder = '/add-reminder';
  static const String editReminder = '/edit-reminder';
  static const String reminderDetails = '/reminder-details';

  static Route<dynamic>? onGenerate(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case addReminder:
        return MaterialPageRoute(builder: (_) => const AddReminderScreen());
      case editReminder:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(builder: (_) => EditReminderScreen(reminderId: args?['id']));
      case reminderDetails:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(builder: (_) => ReminderDetailsScreen(reminderId: args?['id']));
      default:
        return null;
    }
  }
}
