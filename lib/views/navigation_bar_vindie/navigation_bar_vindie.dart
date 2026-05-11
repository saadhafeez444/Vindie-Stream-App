import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../analytics_dashboard/content_analytics.dart';
import '../custom_navigation_bar/custom_navigation_bar.dart';
import '../dedicated_dashboard_screen/dedicated_profile_screen.dart';
import '../home_screen/one_by_one_search.dart';
import '../movies/watch_list_screen.dart';
import '../profile/profile.dart';




class NavigationScreenPrevious extends StatefulWidget {


  const NavigationScreenPrevious({
    super.key,

  });

  @override
  State<NavigationScreenPrevious> createState() => _NavigationScreenPreviousState();
}

class _NavigationScreenPreviousState extends State<NavigationScreenPrevious> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    List<Widget> screenList = [

      HomeScreenSearching(),
      DashboardScreen(),
      ContentScreen(),
      WatchListScreen(),
      // If the user is null, show a dummy profile screen or login screen
      user != null
          ? UserProfileScreen(uid: user.uid)
          : Center(child: Text("Please sign in to view your profile")),


    ];
    return Scaffold(
      body: screenList.elementAt(selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
        backgroundColor: Color(0xff6a11cb),
        onTap: (val) {
          selectedIndex = val;
          setState(() {});
        },
        currentIndex: selectedIndex,
        items: [
          BottomNavigationBarItem(
              icon: Icon(
                Icons.home,
                color: selectedIndex == 0 ? Colors.white : Colors.grey,
              ),
              label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(
                Icons.dashboard,
                color: selectedIndex == 1 ? Colors.white : Colors.grey,
              ),
              label: 'Dashboard'),
          BottomNavigationBarItem(
              icon: Icon(
                Icons.analytics_outlined,
                color: selectedIndex == 2 ? Colors.white : Colors.grey,
              ),
              label: 'Analytics'),
          BottomNavigationBarItem(
              icon: Icon(
                Icons.watch_later_outlined,
                color: selectedIndex == 3 ? Colors.white : Colors.grey,
              ),
              label: 'Watchlist'),
          BottomNavigationBarItem(
              icon: Icon(
                Icons.account_circle_outlined,
                color: selectedIndex == 4 ? Colors.white : Colors.grey,
              ),
              label: 'Profile'),

        ],
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,

        selectedLabelStyle: TextStyle(fontSize: 10, color: Colors.white),
        unselectedLabelStyle: TextStyle(fontSize: 10, color: Colors.grey),
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}