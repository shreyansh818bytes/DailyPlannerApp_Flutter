import 'package:daily_planner_app/global.dart';
import 'package:daily_planner_app/screens/choose_calendars_screen.dart';
import 'package:daily_planner_app/screens/sign_in_screen.dart';
import 'package:daily_planner_app/screens/task_list_screen.dart';
import 'package:daily_planner_app/utils/app_colors.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daily Planner',
      theme: ThemeData(
          primaryColor: AppColors.primary,
          scaffoldBackgroundColor: AppColors.background,
          textButtonTheme: TextButtonThemeData(
            style: ButtonStyle(
                padding: WidgetStateProperty.all<EdgeInsets>(
                    const EdgeInsets.only(top: 15, left: 20, bottom: 15, right: 20)),
                foregroundColor: WidgetStateProperty.all<Color>(Colors.white),
                backgroundColor:
                    WidgetStateProperty.all<Color>(AppColors.primary),
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28.0),
                ))),
          )),
      routes: <String, WidgetBuilder>{
        '/': (_) => const SignInHandlerScreen(),
        '/choose_calendar': (_) => const ChooseCalendarsScreen(),
        '/home': (_) => const TaskListScreen(),
      },
      navigatorKey: navigatorKey,
      scaffoldMessengerKey: scaffoldMessengerKey,
      debugShowCheckedModeBanner: false,
    );
  }
}
