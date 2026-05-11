
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../terms_and_conditions/terms_and_conditions.dart';


class AnalyticsScreen extends StatefulWidget {
  @override
  _AnalyticsScreenState createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  List<Map<String, dynamic>> videos = [
    {"title": "Lovely By Surprise", "views": 1, "image": "assets/images/roma5.jpg"},
    {"title": "You Are My Love", "views": 3, "image": "assets/images/roma4.jpg"},
    {"title": "Flute", "views": 3, "image": "assets/images/fantasy2.webp"},
    {"title": "High Lander", "views": 3, "image": "assets/images/fantasy3.jpg"},
    {"title": "Lovely By Surprise", "views": 1, "image": "assets/images/roma5.jpg"},
    {"title": "You Are My Love", "views": 3, "image": "assets/images/roma4.jpg"},
    {"title": "Flute", "views": 3, "image": "assets/images/fantasy2.webp"},
    {"title": "High Lander", "views": 3, "image": "assets/images/fantasy3.jpg"},
  ];
  List<Map<String, dynamic>> graphs = [
    {"type": "Line Chart"},
    {"type": "Pie Chart"},
    {"type": "Bar Chart"},
  ];

  Map<String, bool> liked = {};
  Map<String, bool> commented = {};

  @override
  void initState() {
    super.initState();
    for (var video in videos) {
      liked[video["title"]] = false;
      commented[video["title"]] = false;
    }
  }

  void toggleLike(String title) {
    setState(() {
      liked[title] = !liked[title]!;
    });
  }

  void toggleComment(String title) {
    setState(() {
      commented[title] = !commented[title]!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff6a11cb),
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        centerTitle: true,
        title: GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => TermsScreen()));
            },
            child: Text("Analytics", style: TextStyle(color: Colors.white))),
        backgroundColor: Color(0xff6a11cb),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Graphs Section
            Container(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: graphs.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: MediaQuery.of(context).size.width * 0.94,
                    margin: EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: Color(0xff7d2de3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(child: buildGraph(graphs[index]["type"])),
                  );

                },
              ),

            ),
            SizedBox(height: 20),

            Column(
              children: videos.map((video) => buildVideoCard(video)).toList(),
            ),

          ],
        ),
      ),
    );
  }

  Widget buildGraph(String type) {
    if (type == "Line Chart") {

      return LineChart(
        LineChartData(
          titlesData: FlTitlesData(
            show: true,
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40, // ✅ Adds space from left corner
                getTitlesWidget: (value, meta) {
                  return Padding(
                    padding: EdgeInsets.only(left: 8), // ✅ Moves text away from edge
                    child: Text(
                      value.toString(),
                      style: TextStyle(
                        color: Colors.white, // ✅ White Left Text
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
            ),
            rightTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true, // ✅ Enable Right-Side Labels
                reservedSize: 40, // ✅ Adds space from right corner
                getTitlesWidget: (value, meta) {
                  return Padding(
                    padding: EdgeInsets.only(right: 8), // ✅ Moves text away from edge
                    child: Text(
                      value.toString(),
                      style: TextStyle(
                        color: Colors.white, // ✅ White Right Text
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toString(),
                    style: TextStyle(
                      color: Colors.white, // ✅ White Bottom Text
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
                reservedSize: 24, // Adjust space for labels
              ),
            ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true, // ✅ Show top labels
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toString(),
                    style: TextStyle(
                      color: Colors.white, // ✅ White Top Text
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
                reservedSize: 24, // Adjust space for labels
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            show: true,
            drawHorizontalLine: true,
            drawVerticalLine: true,
            getDrawingHorizontalLine: (value) => FlLine(
              color: Colors.white, // ✅ White Grid Lines
              strokeWidth: 0.5,
            ),
            getDrawingVerticalLine: (value) => FlLine(
              color: Colors.white, // ✅ White Grid Lines
              strokeWidth: 0.5,
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: [FlSpot(0, 1), FlSpot(1, 2), FlSpot(2, 1.5), FlSpot(3, 3)],
              isCurved: true,
              color: Colors.blue,
              barWidth: 3,
            ),
            LineChartBarData(
              spots: [FlSpot(0, 2), FlSpot(1, 1), FlSpot(2, 3), FlSpot(3, 2)],
              isCurved: true,
              color: Colors.red,
              barWidth: 3,
            ),
            LineChartBarData(
              spots: [FlSpot(0, 3), FlSpot(1, 2), FlSpot(2, 2.5), FlSpot(3, 1)],
              isCurved: true,
              color: Colors.green,
              barWidth: 3,
            ),
          ],
        ),
      );

    } else if (type == "Pie Chart") {
      return PieChart(
        PieChartData(
          sections: [
            PieChartSectionData(color: Colors.blue, value: 35, title: "35%"),
            PieChartSectionData(color: Colors.red, value: 25, title: "25%"),
            PieChartSectionData(color: Colors.green, value: 20, title: "20%"),
            PieChartSectionData(color: Colors.orange, value: 20, title: "20%"),
          ],
        ),
      );
    } else {

      return BarChart(
        BarChartData(
          titlesData: FlTitlesData(
            show: true,
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40, // ✅ Adds space from left corner
                getTitlesWidget: (value, meta) {
                  return Padding(
                    padding: EdgeInsets.only(left: 8), // ✅ Moves text away from edge
                    child: Text(
                      value.toString(),
                      style: TextStyle(
                        color: Colors.white, // ✅ White Left Text
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
            ),
            rightTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true, // ✅ Enable Right-Side Labels
                reservedSize: 40, // ✅ Adds space from right corner
                getTitlesWidget: (value, meta) {
                  return Padding(
                    padding: EdgeInsets.only(right: 8), // ✅ Moves text away from edge
                    child: Text(
                      value.toString(),
                      style: TextStyle(
                        color: Colors.white, // ✅ White Right Text
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  return Text(
                    "Label $value",
                    style: TextStyle(
                      color: Colors.white, // ✅ White Bottom Text
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
                reservedSize: 24, // Adjust space for labels
              ),
            ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true, // ✅ Show top labels
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toString(),
                    style: TextStyle(
                      color: Colors.white, // ✅ White Top Text
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
                reservedSize: 24, // Adjust space for labels
              ),
            ),
          ),
          borderData: FlBorderData(
            show: true,
            border: Border.all(color: Colors.white, width: 1), // ✅ White Border
          ),
          gridData: FlGridData(
            show: true,
            drawHorizontalLine: true,
            drawVerticalLine: true,
            getDrawingHorizontalLine: (value) => FlLine(
              color: Colors.white, // ✅ White Grid Lines
              strokeWidth: 0.5,
            ),
            getDrawingVerticalLine: (value) => FlLine(
              color: Colors.white, // ✅ White Grid Lines
              strokeWidth: 0.5,
            ),
          ),
          barGroups: [
            BarChartGroupData(
              x: 0,
              barRods: [
                BarChartRodData(
                  toY: 4,
                  color: Colors.blue,
                  width: 16,
                  borderRadius: BorderRadius.circular(6),
                ),
                BarChartRodData(
                  toY: 3,
                  color: Colors.red,
                  width: 16,
                  borderRadius: BorderRadius.circular(6),
                ),
              ],
            ),
            BarChartGroupData(
              x: 1,
              barRods: [
                BarChartRodData(
                  toY: 5,
                  color: Colors.green,
                  width: 16,
                  borderRadius: BorderRadius.circular(6),
                ),
                BarChartRodData(
                  toY: 2,
                  color: Colors.orange,
                  width: 16,
                  borderRadius: BorderRadius.circular(6),
                ),
              ],
            ),
            BarChartGroupData(
              x: 2,
              barRods: [
                BarChartRodData(
                  toY: 3,
                  color: Colors.purple,
                  width: 16,
                  borderRadius: BorderRadius.circular(6),
                ),
                BarChartRodData(
                  toY: 4,
                  color: Colors.yellow,
                  width: 16,
                  borderRadius: BorderRadius.circular(6),
                ),
              ],
            ),
          ],
        ),
      );



    }
  }


  Widget buildVideoCard(Map<String, dynamic> video) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Color(0xff7d2de3),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(video["image"], width: 50, height: 50, fit: BoxFit.fill),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(video["title"], style: TextStyle(color: Colors.white, fontSize: 14)),
          ),
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.thumb_up, color: liked[video["title"]]! ? Colors.red : Colors.white),
                onPressed: () => toggleLike(video["title"]),
              ),
              IconButton(
                icon: Icon(Icons.comment, color: commented[video["title"]]! ? Colors.blue : Colors.white),
                onPressed: () => toggleComment(video["title"]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}





// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:vindie_stream_app/views/terms_and_conditions/terms_and_conditions.dart';
//
// class AnalyticsScreen extends StatefulWidget {
//   @override
//   _AnalyticsScreenState createState() => _AnalyticsScreenState();
// }
//
// class _AnalyticsScreenState extends State<AnalyticsScreen> {
//   List<Map<String, dynamic>> videos = [
//     {"title": "Lovely By Surprise", "views": 1, "image": "assets/images/roma5.jpg"},
//     {"title": "You Are My Love", "views": 3, "image": "assets/images/roma4.jpg"},
//     {"title": "Flute", "views": 3, "image": "assets/images/fantasy2.webp"},
//     {"title": "High Lander", "views": 3, "image": "assets/images/fantasy3.jpg"},
//   ];
//
//   List<Map<String, dynamic>> graphs = [
//     {"type": "Line Chart"},
//     {"type": "Pie Chart"},
//     {"type": "Bar Chart"},
//   ];
//
//   Map<String, bool> liked = {};
//   Map<String, bool> commented = {};
//
//   @override
//   void initState() {
//     super.initState();
//     for (var video in videos) {
//       liked[video["title"]] = false;
//       commented[video["title"]] = false;
//     }
//   }
//
//   void toggleLike(String title) {
//     setState(() {
//       liked[title] = !liked[title]!;
//     });
//   }
//
//   void toggleComment(String title) {
//     setState(() {
//       commented[title] = !commented[title]!;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xff6a11cb),
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           icon: Icon(Icons.arrow_back, color: Colors.white),
//         ),
//         centerTitle: true,
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             GestureDetector(
//               onTap: () {
//                 Navigator.push(context, MaterialPageRoute(builder: (context) => TermsScreen()));
//               },
//               child: Text("Vindie Stream", style: TextStyle(color: Colors.white)),
//             ),
//             SizedBox(width: 10),
//             IconButton(
//               icon: Icon(Icons.menu, color: Colors.white),
//               onPressed: () {
//                 Scaffold.of(context).openEndDrawer();
//               },
//             ),
//           ],
//         ),
//         backgroundColor: Color(0xff6a11cb),
//         elevation: 0,
//       ),
//       endDrawer: buildDrawer(),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(
//               height: 220,
//               child: ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 itemCount: graphs.length,
//                 itemBuilder: (context, index) {
//                   return Container(
//                     width: MediaQuery.of(context).size.width * 0.94,
//                     margin: EdgeInsets.symmetric(horizontal: 10),
//                     decoration: BoxDecoration(
//                       color: Color(0xff7d2de3),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Center(child: buildGraph(graphs[index]["type"])),
//                   );
//                 },
//               ),
//             ),
//             SizedBox(height: 20),
//             Column(
//               children: videos.map((video) => buildVideoCard(video)).toList(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget buildDrawer() {
//     return Drawer(
//       child: Container(
//         color: Colors.white10,
//         child: ListView(
//           padding: EdgeInsets.zero,
//           children: [
//             DrawerHeader(
//               decoration: BoxDecoration(color: Color(0xff6a11cb)),
//               child: Text(
//                 'Filters',
//                 style: TextStyle(color: Colors.white, fontSize: 22),
//               ),
//             ),
//             ListTile(
//               leading: Icon(Icons.filter_alt, color: Colors.white),
//               title: Text("Free to me", style: TextStyle(color: Colors.white)),
//               onTap: () {},
//             ),
//             ExpansionTile(
//               title: Text("Genre", style: TextStyle(color: Colors.white)),
//               children: [
//                 CheckboxListTile(
//                   title: Text("Action", style: TextStyle(color: Colors.white)),
//                   value: true,
//                   onChanged: (val) {},
//                 ),
//                 CheckboxListTile(
//                   title: Text("Drama", style: TextStyle(color: Colors.white)),
//                   value: false,
//                   onChanged: (val) {},
//                 ),
//               ],
//             ),
//             ExpansionTile(
//               title: Text("Video Quality", style: TextStyle(color: Colors.white)),
//               children: [
//                 CheckboxListTile(
//                   title: Text("4K UHD", style: TextStyle(color: Colors.white)),
//                   value: true,
//                   onChanged: (val) {},
//                 ),
//               ],
//             ),
//             ExpansionTile(
//               title: Text("Content Type", style: TextStyle(color: Colors.white)),
//               children: [
//                 CheckboxListTile(
//                   title: Text("Movies", style: TextStyle(color: Colors.white)),
//                   value: true,
//                   onChanged: (val) {},
//                 ),
//                 CheckboxListTile(
//                   title: Text("TV Shows", style: TextStyle(color: Colors.white)),
//                   value: false,
//                   onChanged: (val) {},
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget buildVideoCard(Map<String, dynamic> video) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//       padding: EdgeInsets.all(15),
//       decoration: BoxDecoration(
//         color: Color(0xff7d2de3),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Row(
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(8),
//             child: Image.asset(video["image"], width: 50, height: 50, fit: BoxFit.fill),
//           ),
//           SizedBox(width: 10),
//           Expanded(
//             child: Text(video["title"], style: TextStyle(color: Colors.white, fontSize: 14)),
//           ),
//           Row(
//             children: [
//               IconButton(
//                 icon: Icon(Icons.thumb_up, color: liked[video["title"]]! ? Colors.red : Colors.white),
//                 onPressed: () => toggleLike(video["title"]),
//               ),
//               IconButton(
//                 icon: Icon(Icons.comment, color: commented[video["title"]]! ? Colors.blue : Colors.white),
//                 onPressed: () => toggleComment(video["title"]),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget buildGraph(String type) {
//     return Container(
//       padding: EdgeInsets.all(10),
//       child: Text("$type Graph Placeholder", style: TextStyle(color: Colors.white)),
//     );
//   }
// }
