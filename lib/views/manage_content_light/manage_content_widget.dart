import 'package:flutter/material.dart';

import '../../model/movies_model_class.dart';
import '../analytics_dashboard/content_analytics.dart';
import '../dedicated_dashboard_screen/dedicated_profile_screen.dart';
import '../upload_video_screen_third/upload_video_screen_third.dart';
import '../welcome_screen/movie_details.dart';

class ManageContentWidget extends StatefulWidget {
  final Map<String, List<Movie>> movieCategoryMap;
  final bool isSearching;
  final List<Movie> searchResults;

  const ManageContentWidget({
    Key? key,
    required this.movieCategoryMap,
    required this.isSearching,
    required this.searchResults,
  }) : super(key: key);


  @override
  State<ManageContentWidget> createState() => _ManageContentWidgetState();
}

class _ManageContentWidgetState extends State<ManageContentWidget> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late List<String> categories;


  @override
  void initState() {
    super.initState();
    categories = widget.movieCategoryMap.keys.toList();
    _tabController = TabController(length: categories.length, vsync: this);
  }

  String? _extractVideoId(String? url) {
    if (url == null) return null;
    final uri = Uri.tryParse(url);
    if (uri == null) return null;
    return uri.queryParameters['v'] ?? url.split('/').last;
  }




  @override
  Widget build(BuildContext context) {
    final selectedCategory = categories[_tabController.index];
    final movieList = widget.isSearching
        ? widget.searchResults
        : widget.movieCategoryMap[selectedCategory]!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Center(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 5), // Only 5px padding on both sides
            child: Row(
              children: List.generate(categories.length, (index) {
                final isSelected = _tabController.index == index;

                return GestureDetector(
                  onTap: () {
                    _tabController.animateTo(index);
                    setState(() {});
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 8), // Spacing between tabs
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF7379BA) : const Color(0xFFEBEBF5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      categories[index],
                      style: TextStyle(
                        color: isSelected ? Colors.white : const Color(0xff21223B),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),






        const SizedBox(height: 12),
        Center(
          child: Container(
            width: double.infinity,
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.67,
              ),
              itemCount: movieList.length,
              itemBuilder: (context, index) {
                final movie = movieList[index];
                final videoId = _extractVideoId(movie.youtubeVideoId) ?? '';
                return ManageContentCard(
                  episodeNumber: index + 1,
                  videoId: videoId,
                  onTap: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (_) => MovieDetailScreen(movie: movie),
                    //   ),
                    // );
                  },
                );
              },
            ),
          ),
        ),
        SizedBox(height: 8,),
      ],
    );
  }
}


class ManageContentCard extends StatelessWidget {
  final int episodeNumber;
  final String videoId;
  final VoidCallback onTap;

  const ManageContentCard(
      {required this.episodeNumber,
        required this.videoId,
        required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(

              child: Container(

                width: 123,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: Color(0xffF5F5F5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        'https://img.youtube.com/vi/$videoId/0.jpg',
                        height: 130,
                        width: 123,
                        fit: BoxFit.fill,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(

                            height: 100,
                            width: 123,
                            color: Color(0xffF5F5F5),
                            child: const Icon(Icons.error, color: Colors.black),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 4),
                    Padding(
                      padding:
                      const EdgeInsets.only(left: 4.0, right: 4.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.info_outline,
                                size: 20, color: Color(0xff7379BA)),
                            onPressed: (){},
                          ),

                          IconButton(
                            onPressed: () {
                              showModalBottomSheet(
                                context: context,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                ),
                                backgroundColor: Colors.white,
                                builder: (context) {
                                  return Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        ListTile(
                                          leading: Image.asset("assets/images/Edit.png" , width: 24,
                                          height: 24,
                                          ),
                                          title: const Text('Edit'),
                                          onTap: () {
                                           Navigator.push(context, MaterialPageRoute(builder: (context)=>
                                           MediaMetadataScreen()));

                                          },
                                        ),
                                        ListTile(
                                          leading: Image.asset("assets/images/chart.png" , width: 24,
                                            height: 24,
                                          ),
                                          title: const Text('View Analytics'),

                                          onTap: () {
                                            // Navigator.pop(context);
                                            Navigator.push(context, MaterialPageRoute(builder: (context) =>
                                                ContentScreen()));
                                          },
                                        ),
                                        ListTile(
                                          leading: Image.asset("assets/images/trash.png" , width: 24,
                                            height: 24,
                                          ),
                                          title: const Text('Delete'),
                                          onTap: () {
                                            Navigator.pop(context);
                                            // Perform delete action
                                          },
                                        ),

                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                            icon: const Icon(Icons.more_vert, size: 20, color: Color(0xff7379BA)),


                          ),

                        ],
                      ),
                    ),

                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

}