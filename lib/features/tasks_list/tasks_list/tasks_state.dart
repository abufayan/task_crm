part of 'tasks_bloc.dart';

sealed class TasksState extends Equatable {
   TasksState();

  @override
  List<Object?> get props => [];
}

/// UI states (rebuild UI)
class TasksInitial extends TasksState {}

class LoadingState extends TasksState {}

class TasksLoaded extends TasksState {}

/// Action states (one-time effects)
abstract class TasksActionState extends TasksState {}

class SuccessFullyAddedToFavourites extends TasksState {
  final String message;
   SuccessFullyAddedToFavourites(this.message);

  @override
  List<Object?> get props => [message];
}

class NavigateToDetailPage extends TasksActionState {}
