import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vindie_stream/views/dashboard_screen/dashboard_screen.dart';
import '../../widgets/logged_in_widget.dart';
import '../analytics_dashboard/content_analytics.dart';
import '../home_screen(videos)/home_screen(videos).dart';
import '../profile_screen/profile_screen_light.dart';
import '../upload_book_screen/upload_book_screen.dart';
import '../upload_movie_screen/upload_movie_screen.dart';
import '../upload_series_screen/upload_series_screen.dart';
import '../upload_short_screen/upload_short_screen.dart';
import 'package:vindie_stream/views/watchlist_detail_screen_api/watchlist_detail_screen_api.dart';



class NavigationScreen extends StatefulWidget {
  const NavigationScreen({Key? key}) : super(key: key);

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}



class _NavigationScreenState extends State<NavigationScreen> {
  int selectedIndex = 0;
  bool _isLoggedIn = false;

  Future<void> _checkLoginStatus() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    setState(() {
      _isLoggedIn = token != null && token.isNotEmpty;
    });
  }

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  final List<dynamic> _icons = [
    Icons.home,
    Icons.dashboard,
    'assets/images/export_nb.png',
    Icons.watch_later,
    Icons.person,
  ];

  final List<String> _labels = [
    'Home',
    'Dashboard',
    '',
    'Watchlist',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    List<Widget> screens = [
      const VideoScreen(),
      AnalyticsScreenLight(),
      // ContentScreen(),
      _isLoggedIn ? Container() : const NotLoggedInWidget(),
      // const MyWatchlistScreen(),
      WatchlistScreen(),
      // const ProfileScreenLight(),
      ProfileScreenLight(),
      // ShortsScreenBackend(),
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(child: screens[selectedIndex]),
          Align(
            alignment: Alignment.bottomCenter,
            child: CustomBottomNavBar(
              icons: _icons,
              labels: _labels,
              selectedIndex: selectedIndex,
              onTap: (index) {
                if (index == 2) {
                  if (_isLoggedIn) {
                    _showUploadModalSheet(context);
                  } else {
                    setState(() {
                      selectedIndex = index;
                    });
                  }
                } else {
                  setState(() {
                    selectedIndex = index;
                  });
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showUploadModalSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Colors.white,
      builder: (context) {
        // 1. Wrap the Padding/Column with a SingleChildScrollView
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              // mainAxisSize: MainAxisSize.min is still correct here
              mainAxisSize: MainAxisSize.min,
              children: [
                // All your existing ListTiles and other widgets here
                ListTile(
                  trailing: Padding(
                    padding: const EdgeInsets.only(left: 9.0),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: const Color(0xffE3E4F1),
                      ),
                      child: Center(
                        child: Image.asset(
                          'assets/images/cross.png',
                          width: 26,
                          height: 26,
                          color: const Color(0xff2C2D54),
                        ),
                      ),
                    ),
                  ),
                  leading: const Text(
                    'Upload',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff2C2D54),
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.94,
                      child: const Divider(
                        color: Color(0xff6B7F9426),
                        height: 1,
                      ),
                    ),
                  ),
                ),
                ListTile(
                  leading: const Text(
                    'Series',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff2C2D54),
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UploadSeriesScreen(),
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: const Text(
                    'Movies',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff2C2D54),
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                 
                      MaterialPageRoute(builder: (context) => MultiStepMovieUploadScreen()),
                    );
                  },
                ),
                ListTile(
                  leading: const Text(
                    'Shorts',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff2C2D54),
                    ),
                  ),
                  title: const Text(
                    '(Shorts videos, Teaser, Trailers etc)',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff6B7F94),
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => UploadShortsScreen()),
                    );
                  },
                ),

                ListTile(
                  leading: const Text(
                    'Comics',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff2C2D54),
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => UploadBookScreen()),
                    );
                  },
                ),
                ListTile(
                  leading: const Text(
                    'Novels',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff2C2D54),
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => UploadBookScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}


class CustomBottomNavBar extends StatelessWidget {
  final List<dynamic> icons;
  final List<String> labels;
  final int selectedIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    Key? key,
    required this.icons,
    required this.labels,
    required this.selectedIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 70,
          decoration: BoxDecoration(
            color: const Color(0xffEBEBF5),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              _buildNavItem(0),
              _buildNavItem(1),
              const SizedBox(width: 48), // space for center button
              _buildNavItem(3),
              _buildNavItem(4),
            ],
          ),
        ),
        Positioned(
          top: -25,
          left: MediaQuery.of(context).size.width / 2 - 30,
          child: Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              color: const Color(0xff7379BA),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Image.asset(icons[2], color: Colors.white, height: 30),
              onPressed: () => onTap(2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNavItem(int index) {
    bool isSelected = selectedIndex == index;
    final icon = icons[index];

    Widget iconWidget;
    if (icon is IconData) {
      iconWidget = Icon(
        icon,
        size: 24,
        color: isSelected ? const Color(0xff7379BA) : Colors.grey.shade500,
      );
    } else if (icon is String) {
      iconWidget = Image.asset(
        icon,
        height: 24,
        color: isSelected ? const Color(0xff7379BA) : Colors.grey.shade500,
      );
    } else {
      iconWidget = const SizedBox.shrink();
    }

    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          iconWidget,
          const SizedBox(height: 4),
          Text(
            labels[index],
            style: TextStyle(
              color: isSelected ? const Color(0xff7379BA) : Colors.grey.shade500,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

}


