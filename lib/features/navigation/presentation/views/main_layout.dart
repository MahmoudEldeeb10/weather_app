import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/navigation/presentation/manager/navigation_cubit/navigation_cubit.dart';
import 'package:weather_app/features/navigation/presentation/manager/navigation_cubit/navigation_state.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, NavigationState>(
      builder: (context, state) {
        final currentIndex = (state as NavigationChanged).index;

        return Scaffold(
          backgroundColor: const Color(0xff2B7CFF),
          body: _screens[currentIndex],
          bottomNavigationBar: Container(
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(35),
                topRight: Radius.circular(35),
              ),
            ),
            child: BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: (index) =>
                  context.read<NavigationCubit>().changeTab(index),
              backgroundColor: Colors.transparent,
              elevation: 0,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.white54,
              type: BottomNavigationBarType.fixed,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_rounded),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.auto_awesome),
                  label: 'AI Insights',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.chat_bubble_outline),
                  label: 'Chat',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

final List<Widget> _screens = [
  const Center(
    child: Text('Home', style: TextStyle(color: Colors.white)),
  ),
  const Center(
    child: Text('AI Insights', style: TextStyle(color: Colors.white)),
  ),
  const Center(
    child: Text('Chat', style: TextStyle(color: Colors.white)),
  ),
];
