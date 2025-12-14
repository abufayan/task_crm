import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hive_ce/hive.dart';
import 'package:task_crm/datamodel.dart/task_model.dart';

part 'tasks_event.dart';
part 'tasks_state.dart';

class TasksBloc extends Bloc<TasksEvent, TasksState> {
  TasksBloc() : super(TasksInitial()) {

    on<AddToFavouritesEvent>(_addToFavourites);

    on<OpenTaskDetailEvent>(_openTaskDetail);
  }

  Future<void> _addToFavourites(
    AddToFavouritesEvent event,
    Emitter<TasksState> emit,
  ) async {
     emit(LoadingState());

  final box = Hive.box<TaskModel>('favourites');
  final task = event.task;

  final exists = box.containsKey(task.id);

  if (exists) {
    // already favourite → remove or unfavourite
    await box.delete(task.id);
    task.isFavourite = false;

    emit(SuccessFullyAddedToFavourites("Removed from favourites 💔"));
  } else {
    // not favourite → add
    task.isFavourite = true;
    await box.put(task.id, task);

    emit(SuccessFullyAddedToFavourites("Added to favourites ❤️"));
  }

  emit(TasksLoaded());
  }

  void _openTaskDetail(
    OpenTaskDetailEvent event,
    Emitter<TasksState> emit,
  ) {
    emit(NavigateToDetailPage());
    emit(TasksLoaded());
  }
}
