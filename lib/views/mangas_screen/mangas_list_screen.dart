import 'package:flutter/material.dart';
import 'package:flutter/material.dart';


import '../upload_graphic_novels_mangas_screen/upload_graphic_novels_mangas_screen.dart';
import 'mangas_detail_screen.dart';
class MangaNewsScreen extends StatefulWidget {
  @override
  State<MangaNewsScreen> createState() => _MangaNewsScreenState();
}

class _MangaNewsScreenState extends State<MangaNewsScreen> {
  final List<Map<String, String>> newsList = [
    {
      "category": "NEW MANGA",
      "title": "'Mushishi' Creator Yuki Urushibara Launches New Man In the Forests of West",
      "author": "Vindstot",
      "date": "Feb 25, 9:41 PM",
      "image": "assets/images/manga1.webp",
      "categoryColor": "0xFF9C27B0",
    },
    {
      "category": "ADAPTS MANGA, NEW ANIME",
      "title": "Manga 'Shuumatsu Touring' Gets TV",
      "author": "DatRandomDude",
      "date": "Feb 24, 1:38 PM",
      "image": "assets/images/manga2.jpg",
      "categoryColor": "0xFFE91E63", // Pink
    },
    {
      "category": "ADAPTS MANGA, NEW ANIME",
      "title": "Manga 'Ninja to Gokudou' Gets TV Anime",
      "author": "Vindstot",
      "date": "Feb 23, 8:09 PM",
      "image": "assets/images/manga3.jpg",
      "categoryColor": "0xFFE91E63",
    },
    {
      "category": "SERIES END",
      "title": "Manga 'Sono Bisque Doll wa Koi wo Suru' Concludes Sev...",
      "author": "Vindstot",
      "date": "Feb 21, 9:08 PM",
      "image": "assets/images/manga4.jpg",
      "categoryColor": "0xFF673AB7", // Deep Purple
    },
    {
      "category": "LIGHT NOVELS, NEW ANIME",
      "title": "Light Novel 'Neko to Ryuu' Gets TV Anime",
      "author": "Vindstot",
      "date": "Feb 21, 9:00 PM",
      "image": "assets/images/mangas.jpg",
      "categoryColor": "0xFFFF4081",
    },

    {
      "category": "NEW MANGA",
      "title": "'Mushishi' Creator Yuki Urushibara Launches New Man...",
      "author": "Vindstot",
      "date": "Feb 25, 9:41 PM",
      "image": "assets/images/manga5.jpg", // Replace with actual images
      "categoryColor": "0xFF9C27B0", // Purple
    },
    {
      "category": "ADAPTS MANGA, NEW ANIME",
      "title": "Manga 'Shuumatsu Touring' Gets TV",
      "author": "DatRandomDude",
      "date": "Feb 24, 1:38 PM",
      "image": "assets/images/manga7.webp",
      "categoryColor": "0xFFE91E63", // Pink
    },
    {
      "category": "ADAPTS MANGA, NEW ANIME",
      "title": "Manga 'Ninja to Gokudou' Gets TV Anime",
      "author": "Vindstot",
      "date": "Feb 23, 8:09 PM",
      "image": "assets/images/manga8.jpg",
      "categoryColor": "0xFFE91E63",
    },
    {
      "category": "SERIES END",
      "title": "Manga 'Sono Bisque Doll wa Koi wo Suru' Concludes Sev...",
      "author": "Vindstot",
      "date": "Feb 21, 9:08 PM",
      "image": "assets/images/manga9.jpg",
      "categoryColor": "0xFF673AB7", // Deep Purple
    },
    {
      "category": "LIGHT NOVELS, NEW ANIME",
      "title": "Light Novel 'Neko to Ryuu' Gets TV Anime",
      "author": "Vindstot",
      "date": "Feb 21, 9:00 PM",
      "image": "assets/images/manga10.jpg",
      "categoryColor": "0xFFFF4081",
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blue.shade50,
          onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => UploadScreen()));
          }, child: Icon(Icons.cloud_upload, color: Color(0xff6a11cb),),),
      backgroundColor: Color(0xff6a11cb),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xff6a11cb),
        elevation: 0,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        // leading: widget(child: Icon(Icons.arrow_back, color: Colors.white,)),
        title: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "Manga ",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              TextSpan(
                text: "News",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        itemCount: newsList.length,
        itemBuilder: (context, index) {
          final item = newsList[index];
          return _buildNewsItem(
            category: item["category"]!,
            title: item["title"]!,
            author: item["author"]!,
            date: item["date"]!,
            imageUrl: item["image"]!,
            categoryColor: Color(int.parse(item["categoryColor"]!)),
          );
        },
      ),

    );
  }

  Widget _buildNewsItem({
    required String category,
    required String title,
    required String author,
    required String date,
    required String imageUrl,
    required Color categoryColor,
  }) {
    return GestureDetector(
      onTap: (){
       Navigator.push(context, MaterialPageRoute(builder: (context) =>
           MangasDetailScreen(img: imageUrl, name: title)));
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Color(0xff7d2de3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imageUrl,
                width: 120,
                height: 100,
                fit: BoxFit.fill,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.toUpperCase(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "$author • $date",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}











