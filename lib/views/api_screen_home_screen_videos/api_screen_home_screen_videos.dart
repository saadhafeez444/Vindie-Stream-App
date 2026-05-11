import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:vindie_stream/model/HomeScreenVideos.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;
 // Make sure this is the correct path to your model file

/// Fetches video data from a POST API endpoint.
///
/// This function sends a POST request with an empty body to the specified
/// API endpoint and returns a [HomeScreenVideosResponse] object upon
/// a successful response.
import 'dart:convert';
import 'package:http/http.dart' as http;


class ApiService {
  static const String apiUrl = 'https://backend-vindie-stream.onrender.com/api/v1/videos/filter-videos';

  static Future<ResponseModel> fetchData() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      // If the server returns a 200 OK response, parse the JSON.
      return responseModelFromJson(response.body);
    } else {
      // If the server did not return a 200 OK response,
      // throw an exception.
      throw Exception('Failed to load data from API');
    }
  }
}

class HomeScreenC extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Book & Anime Categories'),
      ),
      body: FutureBuilder<ResponseModel>(
        future: ApiService.fetchData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final data = snapshot.data!;
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCategorySection(
                      title: 'Top 50 Books 📚',
                      items: data.topFiftyBooks.map((b) => b.title).toList(),
                    ),
                    _buildCategorySection(
                      title: 'Top 50 Comic Books 📖',
                      items: data.topFiftyComicBooks.map((c) => c.title).toList(),
                    ),
                    _buildCategorySection(
                      title: 'Top 50 Anime 🎬',
                      items: data.topFiftyAnime.map((a) => a.title).toList(),
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Center(child: Text('No data found'));
          }
        },
      ),
    );
  }

  Widget _buildCategorySection({required String title, required List<String> items}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Text(
            title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
    height: 140, // Adjust height as needed
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            itemBuilder: (context, index) {
              return Card(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      items[index],
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}