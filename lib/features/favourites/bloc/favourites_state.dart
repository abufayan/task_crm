import 'package:equatable/equatable.dart';
import 'package:task_crm/datamodel.dart/task_model.dart';

sealed class FavouritesState extends Equatable {
  const FavouritesState();
  
  @override
  List<Object> get props => [];
}

final class FavouritesInitial extends FavouritesState {}

final class LoadingState extends FavouritesState {}

final class FavouritesLoaded extends FavouritesState {
  final List<TaskModel> favourites;

  const FavouritesLoaded(this.favourites);

  @override
  List<Object> get props => [favourites];
}

final class FavouritesError extends FavouritesState {
  final String message;

  const FavouritesError(this.message);

  @override
  List<Object> get props => [message];
}
