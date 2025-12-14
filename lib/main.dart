import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:task_crm/datamodel.dart/task_model.dart';
// import 'package:task_crm/features/home/ui/home.dart';
import 'package:task_crm/features/home/ui/home_ui.dart';


void main() async {

   WidgetsFlutterBinding.ensureInitialized();

     await Hive.initFlutter();
    Hive.registerAdapter(TaskModelAdapter());
    await Hive.openBox<TaskModel>('favourites');
  
    runApp( MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}
