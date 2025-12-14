part of 'tasks_bloc.dart';

sealed class TasksEvent extends Equatable {
  const TasksEvent();

  @override
  List<Object?> get props => [];
}

class AddToFavouritesEvent extends TasksEvent {
  final TaskModel task;

  const AddToFavouritesEvent(this.task);

  @override
  List<Object> get props => [task];
}

class OpenTaskDetailEvent extends TasksEvent {}
