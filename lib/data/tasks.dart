
// class Task {
//   final int id;
//   final String title;
//   final String description;
//   final bool isCompleted;
//   final bool isFavourite;

//   Task({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.isCompleted,
//     required this.isFavourite,
//   });
// }

import 'package:task_crm/datamodel.dart/task_model.dart';

final List<TaskModel> dummyTasks = [
  TaskModel(
    id: 1,
    title: "Design login screen",
    description: "Create UI for login and signup flow",
    isCompleted: false,
    isFavourite: false,
  ),
  TaskModel(
    id: 2,
    title: "Integrate REST API",
    description: "Fetch tasks from backend using Dio",
    isCompleted: false,
    isFavourite: false,
  ),
  TaskModel(
    id: 3,
    title: "Fix BLoC navigation bug",
    description: "Resolve blank screen issue after pop",
    isCompleted: true,
    isFavourite: false,
  ),
];
