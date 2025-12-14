// ignore_for_file: unused_element

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<NavigateToFavouritesEvent>(navigateToFavouritesEvent);
    on<HomeInitialLoadEvent>(homeInitialLoadEvent);
    // on<>
  }

    Future<void> homeInitialLoadEvent(HomeInitialLoadEvent event, Emitter<HomeState> emit) async {
    emit(HomeLoadingState());


    // simulate API / DB call
    await Future.delayed(const Duration(seconds: 2));

    emit(HomeLoadingSuccessState());
  }

  FutureOr<void> navigateToFavouritesEvent(NavigateToFavouritesEvent event, Emitter<HomeState> emit) {
    emit(NavigateToFavouritesState());
    emit(HomeInitial());
    // emit(HomeLoadingSuccessState());
  }

}
