import 'package:flutter/material.dart';
class GridViewBuilderExample extends StatelessWidget {
  const GridViewBuilderExample({super.key});

  @override
  Widget build(BuildContext context) {
    var arrColor = [
      Colors.red,
      Colors.amber,
      Colors.orange,
      Colors.grey,
      Colors.blue,
      Colors.green,
      Colors.purpleAccent,
      Colors.brown
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('Grid View Builder'),
      ),
      body: GridView.count(crossAxisCount: 3,
      children: [
        Container(
          color: arrColor[0],
        ),
        Container(
          color: arrColor[1],
        ),
        Container(
          color: arrColor[2],
        ),
        Container(
          color: arrColor[3],
        ),
        Container(
          color: arrColor[4],
        ),
        Container(
          color: arrColor[5],
        ),
        Container(
          color: arrColor[6],
        ),
        Container(
          color: arrColor[7],
        ),

      ],
      ),
    );
  }
}
