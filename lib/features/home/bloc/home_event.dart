part of 'home_bloc.dart';

sealed class HomeEvent extends Equatable {
  // const HomeEvent();

  @override
  List<Object> get props => [];
}

final class LoadHome extends HomeEvent {}

final class RefreshHome extends HomeEvent {}

final class HomeInitialLoadEvent extends HomeEvent {}

final class NavigateToFavouritesEvent extends HomeEvent {

}