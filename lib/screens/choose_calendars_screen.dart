import 'package:daily_planner_app/components/calendar_item.dart';
import 'package:daily_planner_app/components/info_box.dart';
import 'package:daily_planner_app/components/primary_button.dart';
import 'package:daily_planner_app/components/in_app_alert.dart';
import 'package:daily_planner_app/global.dart';
import 'package:daily_planner_app/services/google_api_handler.dart';
import 'package:daily_planner_app/utils/app_colors.dart';
import 'package:daily_planner_app/models/calendar.dart';
import 'package:daily_planner_app/components/loading_spinner.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChooseCalendarsScreen extends StatefulWidget {
  const ChooseCalendarsScreen({super.key});

  @override
  State createState() => _ChooseCalendarsScreenState();
}

class _ChooseCalendarsScreenState extends State<ChooseCalendarsScreen> {
  List<CalendarModel> _calendarList = [];
  final List<bool> _selectedCalendarList = [];
  bool _isContextLoading = true;
  bool _isDoneLoading = false;

  @override
  void initState() {
    super.initState();
    _handleGetCalendarList();
  }

  void _handleGetCalendarList() async {
    final GoogleAPIHandler api = GoogleAPIHandler();
    _calendarList = await api.getCalendarList();

    for (final _ in _calendarList) {
      _selectedCalendarList.add(false);
    }

    setState(() {
      _isContextLoading = false;
    });
  }

  void _onPressSave() async {
    if (!_selectedCalendarList.contains(true)) {
      showInAppAlert(message: 'Please select at least 1 calendar.', variant: AlertVariant.danger);
      return;
    }

    setState(() {
      _isDoneLoading = true;
    });

    final List<String> stringCalendarList = [];
    for (int i = 0; i < _selectedCalendarList.length; i++) {
      if (_selectedCalendarList[i]) {
        stringCalendarList.add(_calendarList[i].toString());
      }
    }

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('calendarList', stringCalendarList);

    if (!mounted) return;

    showInAppAlert(
      message: 'Preferences saved.',
      variant: AlertVariant.success,
    );

    await Future.delayed(const Duration(milliseconds: 1500));
    navigatorKey.currentState?.pushReplacementNamed('/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: _isContextLoading
            ? const Center(child: LoadingSpinner())
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 32),
                    const Text(
                      'Select Calendars',
                      style: TextStyle(
                        fontFamily: 'Futura',
                        fontSize: 22,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const InfoBox(
                      message:
                          'Events and meetings from selected calendars will appear in your daily planner.',
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: ListView.separated(
                        itemCount: _calendarList.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          return CalendarItem(
                            calendar: _calendarList[index],
                            isSelected: _selectedCalendarList[index],
                            onTap: () {
                              setState(() {
                                _selectedCalendarList[index] =
                                    !_selectedCalendarList[index];
                              });
                            },
                            key: Key(_calendarList[index].id),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    PrimaryButton(
                      label: 'Save',
                      isLoading: _isDoneLoading,
                      loadingLabel: 'Saving...',
                      onPressed: _onPressSave,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
      ),
    );
  }
}
