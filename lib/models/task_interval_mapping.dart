import 'dart:developer' as developer;

import 'package:daily_planner_app/models/task.dart';
import 'package:daily_planner_app/models/time_interval.dart';

class TaskIntervalMapping {
  Map<TimeInterval, List<TaskModel>> map = {};

  TaskIntervalMapping({required this.map});

  factory TaskIntervalMapping.fromDateTimeList(List<DateTime> dateTimeList) {
    final Map<TimeInterval, List<TaskModel>> map = {};

    for (int index = 0; index < dateTimeList.length - 1; index++) {
      map[TimeInterval(start: dateTimeList[index], end: dateTimeList[index + 1])] =
          [];
    }

    return TaskIntervalMapping(map: map);
  }

  void populate(List<TaskModel> taskList) {
    final List<TimeInterval> intervalList = map.keys.toList();
    for (final TaskModel task in taskList) {
      for (final TimeInterval interval in intervalList) {
        if (interval.isOverlapping(task.startTime, task.endTime)) {
          developer.log(task.toString());
          map[interval]?.add(task);
        }
      }
    }
  }
}
