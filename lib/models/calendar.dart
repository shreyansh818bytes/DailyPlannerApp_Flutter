import 'dart:convert';

import 'package:googleapis/calendar/v3.dart';

class CalendarModel {
  String id;
  String title;
  String description;
  int colorInt;

  CalendarModel(
      {required this.id,
      required this.title,
      required this.description,
      required this.colorInt});

  factory CalendarModel.mapCalendarListEntry(
      CalendarListEntry calendarListEntry) {
    return CalendarModel(
      id: calendarListEntry.id ?? '',
      title: calendarListEntry.summary ?? '',
      description: calendarListEntry.description ?? '',
      colorInt: int.parse(
          '0xff${calendarListEntry.backgroundColor?.replaceAll('#', '') ?? '000000'}'),
    );
  }

  factory CalendarModel.mapString(String encodedCalendarModel) {
    final Map<String, dynamic> decodedCalendarModel =
        jsonDecode(encodedCalendarModel);

    return CalendarModel(
      id: decodedCalendarModel['id'] ?? '',
      title: decodedCalendarModel['title'] ?? '',
      description: decodedCalendarModel['description'] ?? '',
      colorInt: decodedCalendarModel['colorInt'] ?? 0,
    );
  }

  @override
  String toString() {
    return jsonEncode({
      'id': id,
      'title': title,
      'description': description,
      'colorInt': colorInt,
    });
  }
}
