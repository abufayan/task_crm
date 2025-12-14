// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_crm/features/favourites/bloc/favourites_bloc.dart';
import 'package:task_crm/features/favourites/bloc/favourites_state.dart';

class FavouritesList extends StatefulWidget {
   FavouritesList({super.key});

  @override
  State<FavouritesList> createState() => _FavouritesListState();
}

class _FavouritesListState extends State<FavouritesList> {
  late final FavouritesBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = new FavouritesBloc();
    bloc.add(GetFavouritesEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocBuilder<FavouritesBloc, FavouritesState>(
        bloc: bloc,
        builder: (context, state) {
          if (state is LoadingState) {
            return CircularProgressIndicator();
          } else if (state is FavouritesLoaded) {
            final favourites = state.favourites;
            return ListView.builder(
              itemCount: favourites.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    favourites[index].title,
                  ), // Assuming TaskModel has title
                );
              },
            );
          } else if (state is FavouritesError) {
            return Text("Error: ${state.message}");
          }
          return Text("No favourites yet");
        },
      ),
    );
  }
}
