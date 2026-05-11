import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vindie_stream/views/movies/watch_list_screen.dart';
import '../dedicated_dashboard_screen/dedicated_dashboard_screen.dart';
import '../dedicated_dashboard_screen/dedicated_profile_screen.dart';
import '../home_screen/home_screen.dart';
import '../onboarding_screen/onboarding_screen.dart';
import '../specific_channel_page/specific_channel_page.dart';
import 'detail_screen.dart';
import 'drama_widget_explore.dart';

class DetailScreenForMovies extends StatefulWidget {
  final String img;
  final String name;


  const DetailScreenForMovies({super.key, required this.img, required this.name});

  @override
  _DetailScreenForMoviesState createState() => _DetailScreenForMoviesState();
}

class _DetailScreenForMoviesState extends State<DetailScreenForMovies> {
  int selectedTab = 0;
  List<Movie> watchList = [];

  @override
  void initState() {
    super.initState();
    _loadWatchList();
  }

  Future<void> _loadWatchList() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? watchListString = prefs.getString('watchList');

    if (watchListString != null) {
      List<dynamic> decodedList = json.decode(watchListString);
      setState(() {
        watchList = decodedList.map((item) => Movie.fromJson(item)).toList();
      });
    }
  }

  Future<void> _saveToWatchList() async {
    Movie movie = Movie(title: widget.name, imageUrl: widget.img, tag: 'tag');

    // Prevent duplicate entries
    if (watchList.any((m) => m.title == movie.title)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${movie.title} is already in Watchlist")),
      );
      return;
    }

    watchList.add(movie);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String encodedList = json.encode(watchList.map((m) => m.toJson()).toList());
    await prefs.setString('watchList', encodedList);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${movie.title} added to Watchlist")),
    );
  }

  void _showWatchlistDialog() {
    bool isChecked = false;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), // Rounded Corners
          titlePadding: EdgeInsets.all(16), // Add padding for spacing
          title: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Movie Image at the Top
              ClipRRect(
                borderRadius: BorderRadius.circular(50), // Circular Shape
                child: Image.asset(
                  widget.img, // Movie Image
                  width: 80,  // Set width
                  height: 80, // Set height
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 10), // Spacing below image
              Text(
                "Save to Watchlist?",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Row(
                mainAxisSize: MainAxisSize.min, // Prevent overflow
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (value) {
                      setState(() {
                        isChecked = value!;
                      });
                    },
                  ),
                  Expanded( // Wrap text to prevent overflow
                    child: Text(
                      "Add ${widget.name} to Watchlist",
                      style: TextStyle(fontSize: 16),
                      overflow: TextOverflow.ellipsis, // Handle long text
                    ),
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel", style: TextStyle(color: Colors.red)),
            ),
            ElevatedButton(
              onPressed: () {
                if (isChecked) {
                  _saveToWatchList();
                }
                Navigator.pop(context);
              },
              child: Text("Save"),
            ),
          ],
        );

      },
    );
  }

  List<Movie> romanticMovies = [

    Movie(title: "The Lover", imageUrl: "assets/images/roma1.jpg", tag: "NEW EPISODE"),
    Movie(title: "Me Before You", imageUrl: "assets/images/mebeforeyou.jpg", tag: "NEW EPISODE"),
    Movie(title: "Follow Our Heart", imageUrl: "assets/images/roma3.jpg", tag: "NEW SEASON"),
    Movie(title: "Lovely By Surprise", imageUrl: "assets/images/roma4.jpg", tag: "NEW MOVIE"),
    Movie(title: "You Are My Love", imageUrl: "assets/images/roma5.jpg", tag: "NEW MOVIE"),
    Movie(title: "Hooked Up", imageUrl: "assets/images/horror1.jpg", tag: "NEW EPISODE"),
    Movie(title: "Bhoot", imageUrl: "assets/images/bhoot.jpg", tag: "NEW EPISODE"),
    Movie(title: "The House Under The Clock", imageUrl: "assets/images/horror2.webp", tag: "NEW SEASON"),
    Movie(title: "The Dark", imageUrl: "assets/images/horror3.jpg", tag: "NEW MOVIE"),
    Movie(title: "The People Under The Stairs", imageUrl: "assets/images/horror4.jpg", tag: "NEW MOVIE"),


    Movie(title: "Pendekar Awang", imageUrl: "assets/images/action1.jpg", tag: "NEW EPISODE"),
    Movie(title: "Die Alone", imageUrl: "assets/images/action2.jpg", tag: "NEW EPISODE"),
    Movie(title: "Murder Company", imageUrl: "assets/images/action3.jpg", tag: "NEW SEASON"),
    Movie(title: "Brave Heart", imageUrl: "assets/images/action4.jpg", tag: "NEW MOVIE"),
    Movie(title: "The Crew", imageUrl: "assets/images/action5.webp", tag: "NEW MOVIE"),

    Movie(title: "Enchanted", imageUrl: "assets/images/fantasy1.jpg", tag: "NEW EPISODE"),
    Movie(title: "Song Of The Sea", imageUrl: "assets/images/fantasy2.webp", tag: "NEW EPISODE"),
    Movie(title: "High Lander", imageUrl: "assets/images/fantasy3.jpg", tag: "NEW SEASON"),
    Movie(title: "The Magic Flute", imageUrl: "assets/images/fantasy4.jpg", tag: "NEW MOVIE"),
    Movie(title: "Legacies", imageUrl: "assets/images/fantasy5.jpg", tag: "NEW MOVIE"),

    Movie(title: "Love Happens", imageUrl: "assets/images/emotional1.jpg", tag: "NEW EPISODE"),
    Movie(title: "One Day", imageUrl: "assets/images/emotional2.jpg", tag: "NEW EPISODE"),
    Movie(title: "It Ends With Us", imageUrl: "assets/images/emotional3.jpg", tag: "NEW SEASON"),
    Movie(title: "The Magic Flute", imageUrl: "assets/images/fantasy4.jpg", tag: "NEW MOVIE"),
    Movie(title: "6 Balloons", imageUrl: "assets/images/emotional5.avif", tag: "NEW MOVIE"),

    Movie(title: "General Education", imageUrl: "assets/images/education1.jpg", tag: "NEW EPISODE"),
    Movie(title: "Great Debaters", imageUrl: "assets/images/education2.webp", tag: "NEW EPISODE"),
    Movie(title: "School Life", imageUrl: "assets/images/education3.webp", tag: "NEW SEASON"),
    Movie(title: "All Together Now", imageUrl: "assets/images/education4.jpg", tag: "NEW MOVIE"),
    Movie(title: "Bad Education", imageUrl: "assets/images/education5.jpg", tag: "NEW MOVIE"),

    Movie(title: "A Question Of Faith", imageUrl: "assets/images/rel1.jpg", tag: "NEW EPISODE"),
    Movie(title: "Nothing Without God", imageUrl: "assets/images/rel2.jpg", tag: "NEW EPISODE"),
    Movie(title: "One Last Prayer", imageUrl: "assets/images/rel3.jpg", tag: "NEW SEASON"),
    Movie(title: "Heaven Is For Real", imageUrl: "assets/images/rel4.jpg", tag: "NEW MOVIE"),
    Movie(title: "Miracles From Heaven", imageUrl: "assets/images/rel5.jpg", tag: "NEW MOVIE"),
    Movie(title: "The Lover", imageUrl: "assets/images/roma1.jpg", tag: "NEW EPISODE"),
  ];
  bool isLiked = false;
  bool isNotForMe = false;

  void _toggleLike() {
    setState(() {
      isLiked = !isLiked;
    });
  }

  void _toggleNotForMe() {
    setState(() {
      isNotForMe = !isNotForMe;
    });
  }

  void _shareContent() {
    Share.share("Check out this awesome content!");
  }
  bool isSubscribed = false;


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xff6a11cb),
      appBar: AppBar(
        backgroundColor: Color(0xff6a11cb),
        title: Text(widget.name, style: TextStyle(fontSize:22, fontWeight: FontWeight.w700,
            color: Colors.white),),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),

        actions: [
          IconButton(
            icon: Icon(Icons.add, color: Colors.white),
            onPressed: _showWatchlistDialog,
          ),
          IconButton(
            icon: Icon(Icons.bookmark, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => WatchListScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Movie Poster
            Container(
              height: 240,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(widget.img),
                  fit: BoxFit.fill,
                ),
              ),
            ),

            // Movie Title
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                widget.name,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 16.0),
            //   child: Container(
            //     padding: EdgeInsets.all(12),
            //     decoration: BoxDecoration(
            //       color: Colors.grey[900],
            //       borderRadius: BorderRadius.circular(6),
            //     ),
            //     child: Row(
            //       children: [
            //         Icon(Icons.workspace_premium, color: Colors.amber),
            //         SizedBox(width: 8),
            //         Expanded(
            //           child: GestureDetector(
            //             onTap: () {
            //               showDialog(
            //                 context: context,
            //                 barrierDismissible: true,
            //                 builder: (BuildContext context) {
            //                   return AlertDialog(
            //                     backgroundColor: Colors.white,
            //                     title: Text("Login Required"),
            //                     content: Text("Create Account or Login to access more features."),
            //                     actions: [
            //                       TextButton(
            //                         onPressed: () {
            //                           Navigator.pop(context);
            //
            //                         },
            //                         child: Text("Skip", style: TextStyle(fontWeight: FontWeight.w700)),
            //                       ),
            //                       TextButton(
            //                         onPressed: () {
            //
            //                           Navigator.push(
            //                             context,
            //                             MaterialPageRoute(
            //                               builder: (context) => OnboardingScreen(),
            //                             ),
            //                           );
            //                         },
            //                         child: Text("Login", style: TextStyle(fontWeight: FontWeight.w700)),
            //                       ),
            //                     ],
            //                   );
            //                 },
            //               );
            //             },
            //             child: Text(
            //               "Join Us For More Features",
            //               style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            //             ),
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            //
            // SizedBox(height: 10),
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 16.0),
            //   child: Container(
            //     width: double.infinity,
            //     padding: EdgeInsets.all(12),
            //     decoration: BoxDecoration(
            //       color: Colors.white,
            //       borderRadius: BorderRadius.circular(6),
            //     ),
            //     child: Center(
            //       child: GestureDetector(
            //         onTap: (){
            //           Navigator.push(context, MaterialPageRoute(builder: (context) => DashboardScreen()));
            //         },
            //         child: Text(
            //           "Watch with Us\nCreate Your Account For Upload Content",
            //           textAlign: TextAlign.center,
            //           style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
            //         ),
            //       ),
            //     ),
            //   ),
            // ),
            // Padding(
            //   padding: const EdgeInsets.only(left: 16.0, top: 4),
            //   child: Text(
            //     "Terms apply",
            //     style: TextStyle(color: Colors.grey, fontSize: 12),
            //   ),
            // ),

            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 5,
                      offset: const Offset(0, 5),
                    ),
                  ],
                  color: Color(0xff6a11cb),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: ListTile(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>
                        SpecificChannelPage(
                          // channelImg: "assets/images/app_logo.png",
                          // channelName: "Vindie Stream",
                          creatorId: "",
                        )));
                  },
                  leading: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(image: AssetImage("assets/images/app_logo.png"), fit: BoxFit.fill),

                    ),
                  ),
                  title: Text("Vindie Stream" + "  644K" , style: TextStyle(color: Colors.white),),
                  trailing: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        isSubscribed = !isSubscribed;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: isSubscribed ? Colors.white : Colors.red,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    child: Text(
                      isSubscribed ? "Subscribed" : "Subscribe",
                      style: TextStyle(color: isSubscribed ? Colors.black : Colors.white),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _actionButton(Icons.play_circle_outline, "Trailer", () {
                      showDialog(
                        context: context,
                        barrierDismissible: true,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            backgroundColor: Colors.white,
                            title: Text("Login Required"),
                            content: Text("Create Account or Login to access more features."),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);

                                },
                                child: Text("Skip", style: TextStyle(fontWeight: FontWeight.w700)),
                              ),
                              TextButton(
                                onPressed: () {

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => OnboardingScreen(),
                                    ),
                                  );
                                },
                                child: Text("Login", style: TextStyle(fontWeight: FontWeight.w700)),
                              ),
                            ],
                          );
                        },
                      );
                    }),
                    _actionButton(Icons.add, "Watchlist", () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => WatchListScreen()));
                    }),
                    _actionButton(Icons.thumb_up_off_alt, "Like", _toggleLike, iconColor: isLiked ? Colors.red : Colors.white),
                    _actionButton(Icons.thumb_down_off_alt, "Not for me", _toggleNotForMe, iconColor: isNotForMe ? Colors.black : Colors.white),
                    _actionButton(Icons.share, "Share", _shareContent),
                    _actionButton(Icons.payment_rounded, "Donate", (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) =>DonationScreen()));
                    }),
                  ],
                )
            ),

            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "A rollercoaster journey taking you through an epic love story in a new-age era, topped with hearty laughs and posing questions about love...",
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),

            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Comedy  •  Drama",
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "IMDb 6.5   2h 59min   2023",
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),

            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  _ratingBadge("13+"),
                  _ratingBadge("UHD"),
                  _ratingBadge("HDR10+"),
                ],
              ),
            ),

            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: RichText(
                text: TextSpan(
                  text: "Languages: ",
                  style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                  children: [
                    TextSpan(
                      text: "Audio (1), Subtitles (10)",
                      style: TextStyle(color: Colors.blue, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _tabItem("Explore", 0),
                  _tabItem("More details", 1),

                ],
              ),
            ),
            Divider(color: Colors.grey),

            if (selectedTab == 0) _educationMoviesList(),

            if (selectedTab == 1) _buildDetailsSection(),
          ],
        ),
      ),
    );
  }

  Widget _ratingBadge(String text) {
    return Container(
      margin: EdgeInsets.only(right: 8),
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: Colors.grey[800],
      ),
      child: Text(text, style: TextStyle(color: Colors.white, fontSize: 12)),
    );
  }

  Widget _tabItem(String title, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Text(
        title,
        style: TextStyle(
          color: selectedTab == index ? Colors.white : Colors.grey,
          fontSize: 16,
          fontWeight: selectedTab == index ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _actionButton(IconData icon, String label, VoidCallback onTap, {Color? iconColor}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: iconColor ?? Colors.white, size: 28),
          SizedBox(height: 4),
          Text(label, style: TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _educationMoviesList() {
    return GridView.builder(
      shrinkWrap: true, // Ensures GridView takes only the necessary height
      physics: NeverScrollableScrollPhysics(), // Disables internal scrolling
      padding: EdgeInsets.symmetric(horizontal: 8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Two cards per row
        crossAxisSpacing: 8, // Spacing between columns
        mainAxisSpacing: 4, // Spacing between rows
        childAspectRatio: 0.7, // Adjust the ratio to fit the cards properly
      ),
      itemCount: romanticMovies.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            if(index == romanticMovies.length - 1)
              SizedBox(height: 5,),
            DramasWidgetExplore(moviesClass: romanticMovies[index]),
          ],
        );
      },
    );
  }



  // Movie Details Section



  Widget _buildDetailsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _movieDetailItem("Genre", "Comedy, Drama, International, Romance"),
        _movieDetailItem("Director", "Karan Johar"),
        _movieDetailItem(
          "Cast",
          "Dharmendra, Jaya Bachchan, Shabana Azmi, Ranveer Singh, Alia Bhatt, Aamir Bashir, Kshitee Jog, Anjali Anand, Churni Ganguly, Tota Roy Ch...",
        ),
        _movieDetailItem("Studio", "Dharma Productions, Viacom 18 Motion Pictures"),
        _movieDetailItem("Content advisory", "Violence, alcohol use, foul language"),
      ],
    );
  }

  Widget _movieDetailItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0, bottom: 6, left: 8, right: 8),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xff6a11cb),
          borderRadius: BorderRadius.circular(7),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 5,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 5,
                offset: const Offset(0, 5),
              ),
            ],
            color: Color(0xff6a11cb),
            borderRadius: BorderRadius.circular(7),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text(value, style: TextStyle(color: Colors.white70, fontSize: 14)),
              // Divider(color: Colors.grey[800]),
            ],
          ),
        ),
      ),
    );
  }
}



// showDialog(
// context: context,
// builder: (context) {
// return AlertDialog(
// backgroundColor: Colors.white,
// shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), // Rounded Corners
// titlePadding: EdgeInsets.all(16), // Add padding for spacing
// title: Column(
// mainAxisSize: MainAxisSize.min,
// children: [
// // Movie Image at the Top
// ClipRRect(
// borderRadius: BorderRadius.circular(50), // Circular Shape
// child: Image.asset(
// widget.img, // Movie Image
// width: 80,  // Set width
// height: 80, // Set height
// fit: BoxFit.fill,
// ),
// ),
// SizedBox(height: 10), // Spacing below image
// Text(
// "Save to ReadLater?",
// textAlign: TextAlign.center,
// style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// ),
// ],
// ),
// content: StatefulBuilder(
// builder: (context, setState) {
// return Row(
// mainAxisSize: MainAxisSize.min, // Prevent overflow
// children: [
// Checkbox(
// value: isChecked,
// onChanged: (value) {
// setState(() {
// isChecked = value!;
// });
// },
// ),
// Expanded( // Wrap text to prevent overflow
// child: Text(
// "Add ${widget.name} to ReadLater",
// style: TextStyle(fontSize: 16),
// // overflow: TextOverflow.ellipsis, // Handle long text
// ),
// ),
// ],
// );
// },
// ),
// actions: [
// TextButton(
// onPressed: () => Navigator.pop(context),
// child: Text("Cancel", style: TextStyle(color: Colors.red)),
// ),
// TextButton(
// onPressed: () async {
// if (isChecked) {
// await _toggleSave();
// if (mounted) setState(() {});
// }
// Navigator.pop(context);
// },
// child: Text("Save", style: TextStyle(color: Colors.black),),
// ),
// ],
// );
//
// },
// );