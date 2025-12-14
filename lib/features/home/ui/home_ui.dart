import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_crm/features/drawer/ui/drawer_ui.dart';
import 'package:task_crm/features/favourites/ui/favourites_ui.dart';
import 'package:task_crm/features/home/bloc/home_bloc.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late final HomeBloc homeBloc;

  @override
  void initState() {
    super.initState();
    homeBloc = HomeBloc(); 
    homeBloc.add(HomeInitialLoadEvent()); 
  }

  @override
  void dispose() {
    homeBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<HomeBloc, HomeState>(
      bloc: homeBloc,
      listenWhen: (previous, current) => current is HomeActionState,
      buildWhen: (previous, current) => current is !HomeActionState,
      listener: (context, state) {
        if(state is NavigateToFavouritesState) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => FavouritesList()));
        }
      },
      builder: (context, state) {

        switch(state) {
          case HomeLoadingState(): 
          return Center(
            child: CircularProgressIndicator(), 
          );

          // case HomeActionState():
          //   throw UnimplementedError();
          case HomeInitial():
            return SafeArea(
                child: Scaffold(
                  
                  drawer: DrawerUI(),
                  appBar: AppBar(
                    // automaticallyImplyLeading: false,
                    elevation: 0,
                    title: const Text(
                      'Home',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    actions: [
                      IconButton(
                        tooltip: 'Favourites',
                        onPressed: () {
                          homeBloc.add(NavigateToFavouritesEvent());
                        },
                        icon: const Icon(Icons.favorite_outline),
                      ),
                    ],
                  ),
                  body: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        
                        const Text(
                          'Welcome back 👋',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Here’s what’s happening today',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),

                        const SizedBox(height: 20),

                        // 📊 Info Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              colors: [
                                Colors.blue.shade400,
                                Colors.blue.shade700,
                              ],
                            ),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Today’s Summary',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                '12 Tasks Pending',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // 📋 Section title
                        const Text(
                          'Quick Actions',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // ⚡ Actions row
                        Row(
                          children: [
                            _QuickAction(
                              icon: Icons.add_task,
                              label: 'New Task',
                              onTap: () {},
                            ),
                            const SizedBox(width: 12),
                            _QuickAction(
                              icon: Icons.star_border,
                              label: 'Favourites',
                              onTap: () {
                                homeBloc.add(NavigateToFavouritesEvent());
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            // break;
          // case HomeLoadingState():
            // throw UnimplementedError();
            // break;
          case HomeLoadingSuccessState():
              return SafeArea(
                child: Scaffold(
                  drawer: DrawerUI(),
                  appBar: AppBar(
                    elevation: 0,
                    title: const Text(
                      'Home',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    actions: [
                      IconButton(
                        tooltip: 'Favourites',
                        onPressed: () {
                          homeBloc.add(NavigateToFavouritesEvent());
                        },
                        icon: const Icon(Icons.favorite_outline),
                      ),
                    ],
                  ),
                  body: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        
                        const Text(
                          'Welcome back 👋',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Here’s what’s happening today',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),

                        const SizedBox(height: 20),

                        // 📊 Info Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              colors: [
                                Colors.blue.shade400,
                                Colors.blue.shade700,
                              ],
                            ),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Today’s Summary',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                '12 Tasks Pending',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // 📋 Section title
                        const Text(
                          'Quick Actions',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // ⚡ Actions row
                        Row(
                          children: [
                            _QuickAction(
                              icon: Icons.add_task,
                              label: 'New Task',
                              onTap: () {},
                            ),
                            const SizedBox(width: 12),
                            _QuickAction(
                              icon: Icons.star_border,
                              label: 'Favourites',
                              onTap: () {
                                homeBloc.add(NavigateToFavouritesEvent());
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
              default: 
              return Container(width: 0);

        }
      },
    );

  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.grey.shade100,
          ),
          child: Column(
            children: [
              Icon(icon, size: 28),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
