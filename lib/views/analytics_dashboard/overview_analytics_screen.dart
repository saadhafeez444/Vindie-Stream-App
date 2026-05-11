
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';


class AnalyticsScreenOverView extends StatefulWidget {
  @override
  _AnalyticsScreenOverViewState createState() => _AnalyticsScreenOverViewState();
}

class _AnalyticsScreenOverViewState extends State<AnalyticsScreenOverView> {
  final List<String> tabs = ["Overview", "Content", "Viewers", "Followers"];
  final List<String> timeRanges = ["7 days", "28 days", "60 days", "365 days"];
  final List<String> metrics = ["Post views", "Profile views", "Likes", "Comments", "Shares", "Est. rewards"];

  String selectedTab = "Overview";
  String selectedTimeRange = "7 days";
  String selectedMetric = "Post views";

  Map<String, Map<String, dynamic>> analyticsData = {
    "7 days": {
      "Post views": {"value": 7605, "percentage": -58.1},
      "Profile views": {"value": 72, "percentage": -12.2},
      "Likes": {"value": 1268, "percentage": -73.1},
      "Comments": {"value": 5, "percentage": -61.5},
      "Shares": {"value": 3, "percentage": -62.5},
      "Est. rewards": {"value": 0.00, "percentage": 0.0},
      "Traffic source": {"For You": 84.1, "Personal profile": 12.3, "Sound" : 20.4,
      "Search" : 30.8 , "Following" : 1.9},
    },
    "28 days": {
      "Post views": {"value": 20000, "percentage": -45.2},
      "Profile views": {"value": 150, "percentage": -9.8},
      "Likes": {"value": 5000, "percentage": -50.0},
      "Comments": {"value": 15, "percentage": -40.0},
      "Shares": {"value": 12, "percentage": -50.0},
      "Est. rewards": {"value": 5.00, "percentage": 0.0},
      "Traffic source": {"For You": 79.0, "Personal profile": 30.5,
        "Sound" : 50.4,
        "Search" : 43.8 , "Following" : 6.9
      },
    },
    "60 days": {
      "Post views": {"value": 35000, "percentage": -30.0},
      "Profile views": {"value": 250, "percentage": -5.0},
      "Likes": {"value": 10000, "percentage": -35.0},
      "Comments": {"value": 30, "percentage": -30.0},
      "Shares": {"value": 20, "percentage": -35.0},
      "Est. rewards": {"value": 15.00, "percentage": 10.0},
      "Traffic source": {"For You": 87.5, "Personal profile": 30.0,
        "Sound" : 56.4,
        "Search" : 10.8 , "Following" : 4.9
      },
    },
    "365 days": {
      "Post views": {"value": 120000, "percentage": 10.0},
      "Profile views": {"value": 1000, "percentage": 25.0},
      "Likes": {"value": 40000, "percentage": 15.0},
      "Comments": {"value": 120, "percentage": 20.0},
      "Shares": {"value": 80, "percentage": 18.0},
      "Est. rewards": {"value": 50.00, "percentage": 15.0},
      "Traffic source": {"For You": 87.0, "Personal profile": 15.5,
        "Sound" : 43.4,
        "Search" : 60.8 , "Following" : 8.9
      },
    }
  };

  List<FlSpot> generateChartData(String metric) {
    double percentage = analyticsData[selectedTimeRange]?[metric]?["percentage"] ?? 0.0;
    List<FlSpot> spots = [];
    double baseValue = 10;
    double fluctuation = (percentage / 100) * 5;

    for (int i = 0; i < 7; i++) {
      double value = baseValue + (i * 1.5) + (i.isEven ? fluctuation : -fluctuation);
      spots.add(FlSpot(i.toDouble(), value));
    }
    return spots;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // _buildTabBar(),
              // const SizedBox(height: 10),
              _buildTimeRangeSelector(),
              const SizedBox(height: 15),
              _buildKeyMetrics(),
              const SizedBox(height: 15),
              _buildLineChart(),
              const SizedBox(height: 20),
              _buildTrafficSource(),
            ],
          ),
        ),
      ),
    );
  }



  Widget _buildTimeRangeSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: timeRanges.map((range) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedTimeRange = range;
              });
            },
            child: Container(
              margin : EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: selectedTimeRange == range ? Color(0xff7379BA) : Colors.grey[300],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                range,
                style: TextStyle(
                  color: selectedTimeRange == range ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
  Widget _buildKeyMetrics() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Key Metrics",
          style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 6, // Reduced spacing
          mainAxisSpacing: 6, // Reduced spacing
          childAspectRatio: 2, // Increased to reduce height
          children: metrics.map((metric) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedMetric = metric;
                });
              },
              child: Container(
                height: 150,
                padding: const EdgeInsets.all(6), // Reduced padding
                decoration: BoxDecoration(
                  // color: Color(0xffF7F8FA),
                  color: Color(0xffEBEBF5),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: selectedMetric == metric ? Color(0xff7379BA) : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center, // Center content
                  children: [
                    Text(
                      metric,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                    Text(
                      analyticsData[selectedTimeRange]?[metric]?["value"].toString() ?? "0",
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                    Text(
                      "${analyticsData[selectedTimeRange]?[metric]?["percentage"]}%",
                      style: const TextStyle(fontSize: 12, color: Colors.black),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildLineChart() {
    return Container(
      height: 250,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xffF7F8FA),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Color(0xffF7F8FA), blurRadius: 6, spreadRadius: 2)
        ],
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: true,
            drawHorizontalLine: true,
            getDrawingHorizontalLine: (value) => FlLine(
              color: Colors.black,
              strokeWidth: 1,
            ),
            getDrawingVerticalLine: (value) => FlLine(
              color: Colors.black,
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toInt().toString(),
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  );
                },
                reservedSize: 32,
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  return Text(
                    "T${value.toInt()}",
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  );
                },
                reservedSize: 24,
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(
            show: true,
            border: Border.all(color: Color(0xff7379BA)),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: generateChartData(selectedMetric),
              isCurved: true,
              color: Colors.blue.shade50,
              barWidth: 4,
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  // colors: [Colors.blueAccent.withOpacity(0.3), Colors.transparent],
                  colors: [Color(0xff7379BA) , Color(0xffEBEBF5),],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              dotData: FlDotData(show: false),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildTrafficSource() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xffF7F8FA),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Color(0xffF7F8FA), blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Traffic source", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,
          color: Color(0xff7379BA))),
          const SizedBox(height: 10),
          _buildTrafficBar("For You", analyticsData[selectedTimeRange]!["Traffic source"]!["For You"]),
          _buildTrafficBar("Personal Profile", analyticsData[selectedTimeRange]!["Traffic source"]!["Personal profile"]),
          _buildTrafficBar("Sound", analyticsData[selectedTimeRange]!["Traffic source"]!["Sound"]),
          _buildTrafficBar("Search", analyticsData[selectedTimeRange]!["Traffic source"]!["Search"]),
          _buildTrafficBar("Following", analyticsData[selectedTimeRange]!["Traffic source"]!["Following"]),
        ],
      ),
    );
  }

  Widget _buildTrafficBar(String label, double percentage) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 16, color: Colors.black)),
            Text("${percentage.toStringAsFixed(1)}%", style: const TextStyle(fontWeight: FontWeight.bold,
            color: Colors.black)),
          ],
        ),
        const SizedBox(height: 5),
        LinearProgressIndicator(
          value: percentage / 100,
          backgroundColor: Color(0xffEBEBF5),
          color: label == "For You" ? Color(0xff7379BA) : Color(0xff7379BA),

          minHeight: 8,
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}



