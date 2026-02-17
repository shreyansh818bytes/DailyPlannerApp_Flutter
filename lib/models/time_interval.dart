class TimeInterval {
  DateTime start;
  DateTime end;

  TimeInterval({required this.start, required this.end});

  bool isOverlapping(DateTime taskStartTime, DateTime taskEndTime) =>
      (start.isBefore(taskEndTime) ||
          start.isAtSameMomentAs(taskEndTime)) &&
      (end.isAfter(taskStartTime) ||
          end.isAtSameMomentAs(taskStartTime));
}
