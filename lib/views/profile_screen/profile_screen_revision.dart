import 'package:flutter/material.dart';

import '../../model/movies_model_class.dart';
class ProfileScreenRevision extends StatefulWidget {
  final Map<String , List<Movie>> movieCategoryMap;

  final bool isSearching;
  final List<Movie> searchResults;

  const ProfileScreenRevision({super.key, required this.movieCategoryMap, required this.isSearching, required this.searchResults});

  @override
  State<ProfileScreenRevision> createState() => _ProfileScreenRevisionState();


}

class _ProfileScreenRevisionState extends State<ProfileScreenRevision> {



  late TabController _tabController;
  late List<String> _categories;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
       TabBar(
           isScrollable: true,
           controller: _tabController,
           onTap: (_){
             setState(() {

             });
           },
           tabs: _categories.map((category) => Tab(text: category,)).toList()),
        SizedBox(height: 12,),
       GridView.builder(
           physics: NeverScrollableScrollPhysics

             (),
           shrinkWrap: true,
           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3,
       mainAxisSpacing: 8,
         childAspectRatio: 0.70,
         crossAxisSpacing: 8,
       ), itemBuilder: (context , index) {
             return Stack(
               children: [

               ],
             );
       })
      ],
    );
  }

  @override
  void initState() {
    super.initState();

  }
}
