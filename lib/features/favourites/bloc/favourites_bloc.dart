import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:task_crm/datamodel.dart/task_model.dart';
import 'package:task_crm/features/favourites/bloc/favourites_state.dart';

part 'favourites_event.dart';
// part 'favourites_state.dart';

class FavouritesBloc extends Bloc<FavouritesEvent, FavouritesState> {
  FavouritesBloc() : super(FavouritesInitial()) {
    on<GetFavouritesEvent>((event, emit) async {
      emit(LoadingState());
      try {
        // Box<TaskModel> favoritesBox = Hive.box<TaskModel>('favoritesBox');
        Box<TaskModel> favoritesBox = Hive.box<TaskModel>('favourites');
        List<TaskModel> favourites = favoritesBox.values.toList();
        emit(FavouritesLoaded(favourites));
      } catch (e) {
        emit(FavouritesError(e.toString()));
      } 
    });
  }
}

