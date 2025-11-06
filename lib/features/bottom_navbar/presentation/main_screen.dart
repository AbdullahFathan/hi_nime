import 'package:flutter/material.dart';
import 'package:hi_nime/features/dashboard/presentation/screen/dashboard_screen.dart';
import 'package:hi_nime/features/watch_list/presentation/screen/watch_list_screen.dart';

class MainScreen extends StatefulWidget {
  static const String route = "/main-app";
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Widget> pages = [const DashboardScreen(), const WatchListScreen()];
  int index = 0;

  void onTap(int newIndex) {
    setState(() {
      index = newIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],

      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) => onTap(value),
        currentIndex: index,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            label: "Watchlist",
          ),
        ],
      ),
    );
  }
}
