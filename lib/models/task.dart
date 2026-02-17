import 'package:daily_planner_app/models/task_creator.dart';
import 'package:googleapis/calendar/v3.dart';

class TaskModel {
  String id;
  String title;
  String description;
  String categoryName;
  int colorInt;
  DateTime createdAt;
  TaskCreatorModel creator;
  DateTime startTime;
  DateTime endTime;
  DateTime updatedAt;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryName,
    required this.colorInt,
    required this.createdAt,
    required this.creator,
    required this.startTime,
    required this.endTime,
    required this.updatedAt,
  });

  factory TaskModel.fromEventsItem(
      Event eventsItem, int colorInt, String calendarName,
      [DateTime? startTime, DateTime? endTime]) {
    return TaskModel(
      id: eventsItem.id ?? '',
      title: eventsItem.summary ?? '',
      description: eventsItem.description ?? '',
      categoryName: calendarName,
      colorInt: colorInt,
      createdAt: eventsItem.created ?? DateTime.now(),
      creator: TaskCreatorModel.fromAPIResponseMap(eventsItem.creator),
      startTime: startTime ?? eventsItem.start?.dateTime ?? DateTime.now(),
      endTime: endTime ?? eventsItem.end?.dateTime ?? DateTime.now(),
      updatedAt: eventsItem.updated ?? DateTime.now(),
    );
  }
}
