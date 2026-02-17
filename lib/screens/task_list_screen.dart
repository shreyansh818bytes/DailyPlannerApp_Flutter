import 'dart:developer' as developer;

import 'package:daily_planner_app/global.dart';
import 'package:daily_planner_app/services/google_api_handler.dart';
import 'package:daily_planner_app/models/calendar.dart';
import 'package:daily_planner_app/models/task.dart';
import 'package:daily_planner_app/models/task_interval_mapping.dart';
import 'package:daily_planner_app/components/loading_spinner.dart';
import 'package:daily_planner_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List<CalendarModel> _calendarList = [];
  TaskIntervalMapping? _taskIntervalMapping;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _getCalendarsList();
  }

  void _getCalendarsList() async {
    // Get calendars list from shared preferences.
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String> calendarStringList =
        prefs.getStringList('calendarList') ?? [];
    if (calendarStringList.isNotEmpty) {
      _calendarList = calendarStringList
          .map((calendarString) => CalendarModel.mapString(calendarString))
          .toList();

      // Get Calendar Events
      _getCalendarTaskList();
    } else {
      // Handle Empty Calendar List
      const SnackBar snackBar =
          SnackBar(content: Text('Please choose atleast 1 calendar.'));
      scaffoldMessengerKey.currentState?.showSnackBar(snackBar);
      navigatorKey.currentState?.pushReplacementNamed('/choose_calendar');
    }
  }

  void _getCalendarTaskList() async {
    final GoogleAPIHandler apiHandler = GoogleAPIHandler();
    final List<TaskModel> taskList = [];

    List<TaskModel> calendarList;
    for (final CalendarModel calendar in _calendarList) {
      calendarList = await apiHandler.getEventList(calendar);
      taskList.addAll(calendarList);
    }

    final List<DateTime> dateTimeList = [];
    for (final task in taskList) {
      dateTimeList.add(task.startTime);
      dateTimeList.add(task.endTime);
    }
    developer.log(taskList.toString());
    final uniqueDateTimeList = dateTimeList.toSet().toList();
    uniqueDateTimeList.sort((a, b) => a.compareTo(b));

    _taskIntervalMapping = TaskIntervalMapping.fromDateTimeList(uniqueDateTimeList);
    _taskIntervalMapping!.populate(taskList);

    setState(() {
      _isLoading = false; // TODO Add more elaborate loading system
    });
  }

  void _onPressSignOut() async {
    final GoogleAPIHandler api = GoogleAPIHandler();
    await api.googleSignIn.signOut();
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('calendarList');
    navigatorKey.currentState?.pushReplacementNamed('/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _onPressSignOut,
          ),
          title: const Text('Home'),
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
        ),
        body: Center(
      child: _isLoading
          ? const LoadingSpinner()
          : const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Home Screen',
                  style: TextStyle(fontFamily: 'Futura', fontSize: 44),
                )
              ],
            ),
    ));
  }
}
