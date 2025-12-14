// ignore_for_file: type_literal_in_constant_pattern

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_crm/data/tasks.dart';
import 'package:task_crm/datamodel.dart/task_model.dart';
import 'package:task_crm/features/tasks_list/tasks_list/tasks_bloc.dart';
import 'package:task_crm/widgets/task_card.dart';

class TaskList extends StatefulWidget {
   TaskList({super.key});


  @override
  State<TaskList> createState() => _TaskListState();
}

class _TaskListState extends State<TaskList> {
  late final TasksBloc tasksBloc;


@override
  void initState() {
    super.initState();
    tasksBloc = new TasksBloc();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<TasksBloc, TasksState>(
            bloc: tasksBloc,
            buildWhen: (previous, current) => current is! TasksActionState,
            listenWhen: (previous, current) => current is TasksActionState,

            listener: (context, state) {
              if (state is SuccessFullyAddedToFavourites) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message)),
                );
              }

              if (state is NavigateToDetailPage) {
                // Navigator.push(...)
              }
            },

            builder: (context, state) {
              if (state is LoadingState) {
                return const Center(child: CircularProgressIndicator());
              }

              return ListView.builder(
                  scrollDirection: Axis.vertical,
                  controller: ScrollController(),
                  itemCount: dummyTasks.length,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    TaskModel task = dummyTasks[index];

                    return TaskItemCard(
                      title: task.title,
                      description: task.description,
                      isCompleted: task.isCompleted,
                      isFavourite: task.isFavourite,
                      onTap: () {},
                      onFavouriteTap: () {
                        tasksBloc.add(AddToFavouritesEvent(task));
                      },
                    );
                  },
          );
            },
          )
    );
  }
}
