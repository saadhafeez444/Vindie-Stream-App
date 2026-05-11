import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:flutter/widgets.dart';

import '../../widgets/logged_in_widget.dart';
//
//
// class AnalyticsScreenLight extends StatefulWidget {
//   const AnalyticsScreenLight({Key? key}) : super(key: key);
//
//   @override
//   _AnalyticsScreenLightState createState() => _AnalyticsScreenLightState();
// }
//
// class _AnalyticsScreenLightState extends State<AnalyticsScreenLight> {
//   // State variables to hold the API data
//   bool _isLoading = true;
//   int _totalViews = 0;
//   int _totalSubscribers = 0;
//   int _totalLikes = 0;
//   int _totalShares = 0;
//   String _errorMessage = '';
//
//   @override
//   void initState() {
//     super.initState();
//     _fetchAnalyticsData();
//   }
//
//   // Function to fetch data from the API
//   Future<void> _fetchAnalyticsData() async {
//
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     final String? token = prefs.getString('token');
//
//     if (token == null) {
//       setState(() {
//         _isLoading = false;
//         // Use a specific flag to indicate a login is needed
//         _errorMessage = 'AUTHENTICATION_REQUIRED';
//       });
//       return;
//     }
//
//     const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/users/dashboard";
//
//     try {
//       final response = await http.get(
//         Uri.parse(apiUrl),
//         headers: {
//           'Authorization': 'Bearer $token',
//         },
//       );
//
//       if (response.statusCode == 200) {
//         final Map<String, dynamic> responseBody = jsonDecode(response.body);
//         final Map<String, dynamic> data = responseBody['data'];
//
//         setState(() {
//           _totalViews = data['totalViews'] ?? 0;
//           _totalSubscribers = data['totalSubscribers'] ?? 0;
//           _totalLikes = data['totalLikes'] ?? 0;
//           _totalShares = data['totalShares'] ?? 0;
//           _isLoading = false;
//         });
//       } else {
//         setState(() {
//           _isLoading = false;
//           _errorMessage = 'Failed to load data. Status code: ${response.statusCode}';
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'An error occurred: $e';
//       });
//     }
//   }
//
//   // UI lists, now using dynamic data
//   List<Map<String, dynamic>> get _overviewStats => [
//     {'label': 'Views', 'value': '$_totalViews', 'icon': 'assets/images/eye_close.png'},
//     {'label': 'Subscribers', 'value': '$_totalSubscribers', 'icon': 'assets/images/half_plus.png'},
//     {'label': 'Likes', 'value': '$_totalLikes', 'icon': 'assets/images/like_icons.png'},
//     {'label': 'Shares', 'value': '$_totalShares', 'icon': 'assets/images/share_screen.png'},
//     {'label': 'Support Received', 'value': '\$45', 'icon': 'assets/images/do.png'},
//   ];
//
//
//
//   void showSupportBottomSheet(BuildContext context, {required Function(double) onDonate}) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (_) {
//         // You would need to define this widget
//         return const Text('Support Bottom Sheet');
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xfff9f9fb),
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: const Color(0xfff9f9fb),
//         automaticallyImplyLeading: false,
//         title: const Text(
//           "Analytics",
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body:
//
//       _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : _errorMessage == 'AUTHENTICATION_REQUIRED'
//           ? const NotLoggedInWidget() // Display the custom widget here
//           : _errorMessage.isNotEmpty
//           ? Center(child: Text(_errorMessage, style: const TextStyle(color: Colors.red)))
//           :
//        Padding(
//          padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 75),
//         child:
//
//       ListView(
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   "Overview",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade200,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: const Row(
//                     children: [
//                       Text("Last 28 days", style: TextStyle(fontSize: 12)),
//                       Icon(Icons.arrow_drop_down),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//             const SizedBox(height: 16),
//             Wrap(
//               spacing: 8,
//               runSpacing: 8,
//               children: List.generate(_overviewStats.length, (index) {
//                 var stat = _overviewStats[index];
//                 bool isLast = index == _overviewStats.length - 1;
//                 return Container(
//                   width: isLast
//                       ? MediaQuery.of(context).size.width - 32 // full width minus padding
//                       : (MediaQuery.of(context).size.width / 2) - 24,
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//
//                       Image.asset(stat['icon'], width: 24, height: 24, color: Colors.black),
//                       const SizedBox(height: 8),
//                       Text(stat['value'],
//                           style: const TextStyle(
//                               fontSize: 18, fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 4),
//                       Text(stat['label'],
//                           style: TextStyle(
//                               fontSize: 12, color: Colors.grey.shade600)),
//                     ],
//                   ),
//                 );
//               }),
//             ),
//
//             const SizedBox(height: 24),
//
//           ],
//         ),
//       ),
//     );
//   }
// }


class AnalyticsScreenLight extends StatefulWidget {
  const AnalyticsScreenLight({Key? key}) : super(key: key);

  @override
  _AnalyticsScreenLightState createState() => _AnalyticsScreenLightState();
}

class _AnalyticsScreenLightState extends State<AnalyticsScreenLight> {
  // State variables to hold the API data
  bool _isLoading = true;
  int _totalViews = 0;
  int _totalSubscribers = 0;
  int _totalLikes = 0;
  int _totalShares = 0;
  String _errorMessage = '';

  // The dropdown state can be kept for UI purposes but won't change the data
  String _selectedTimeRange = 'All Time'; // Updated default value
  final List<String> _timeRanges = ['All Time', 'Last 7 days', 'Last 28 days', 'Last 3 months', 'Last 1 year'];

  @override
  void initState() {
    super.initState();
    _fetchAnalyticsData();
  }

  // Function to fetch data from the API
  Future<void> _fetchAnalyticsData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'AUTHENTICATION_REQUIRED';
      });
      return;
    }

    const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/users/dashboard";

    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final Map<String, dynamic> data = responseBody['data'];

        setState(() {
          // Directly use the total counts from the API response
          _totalViews = data['totalViews'] ?? 0;
          _totalSubscribers = data['totalSubscribers'] ?? 0;
          _totalLikes = data['totalLikes'] ?? 0;
          _totalShares = data['totalShares'] ?? 0;
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Failed to load data. Status code: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'An error occurred: $e';
      });
    }
  }

  // UI lists, now using dynamic data
  List<Map<String, dynamic>> get _overviewStats => [
    {'label': 'Views', 'value': '$_totalViews', 'icon': 'assets/images/eye_close.png'},
    {'label': 'Subscribers', 'value': '$_totalSubscribers', 'icon': 'assets/images/half_plus.png'},
    {'label': 'Likes', 'value': '$_totalLikes', 'icon': 'assets/images/like_icons.png'},
    {'label': 'Shares', 'value': '$_totalShares', 'icon': 'assets/images/share_screen.png'},
    {'label': 'Support Received', 'value': '\$45', 'icon': 'assets/images/do.png'},
  ];

  void showSupportBottomSheet(BuildContext context, {required Function(double) onDonate}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return const Text('Support Bottom Sheet');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff9f9fb),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xfff9f9fb),
        automaticallyImplyLeading: false,
        title: const Text(
          "Analytics",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage == 'AUTHENTICATION_REQUIRED'
          ? const NotLoggedInWidget()
          : _errorMessage.isNotEmpty
          ? Center(child: Text(_errorMessage, style: const TextStyle(color: Colors.red)))
          : Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 75),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Overview",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedTimeRange,
                      icon: const Icon(Icons.arrow_drop_down),
                      iconSize: 24,
                      elevation: 16,
                      style: const TextStyle(color: Colors.black, fontSize: 12),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            _selectedTimeRange = newValue;
                          });

                        }
                      },
                      items: _timeRanges.map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(_overviewStats.length, (index) {
                var stat = _overviewStats[index];
                bool isLast = index == _overviewStats.length - 1;
                return Container(
                  width: isLast
                      ? MediaQuery.of(context).size.width - 32
                      : (MediaQuery.of(context).size.width / 2) - 24,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(stat['icon'], width: 24, height: 24, color: Colors.black),
                      const SizedBox(height: 8),
                      Text(stat['value'],
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(stat['label'],
                          style: TextStyle(
                              fontSize: 12, color: Colors.grey.shade600)),
                    ],
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
