import 'package:googleapis/calendar/v3.dart';

class TaskCreatorModel {
  String id;
  String email;
  String name;

  TaskCreatorModel({required this.id, required this.email, required this.name});

  factory TaskCreatorModel.fromAPIResponseMap(EventCreator? eventCreator) {
    return TaskCreatorModel(
      id: eventCreator?.id ?? '',
      email: eventCreator?.email ?? '',
      name: eventCreator?.displayName ?? '',
    );
  }
}
