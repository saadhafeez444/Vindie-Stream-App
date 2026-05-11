
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../home_screen/home_screen.dart';
import '../movies/detail_screen.dart';
import '../movies/drama_widget_explore.dart';
import '../onboarding_screen/onboarding_screen.dart';
import 'mangas_list_screen.dart';
class MangasDetailScreen extends StatefulWidget {
  final String img;
  final String name;


  const MangasDetailScreen({super.key, required this.img, required this.name});

  @override
  _MangasDetailScreenState createState() => _MangasDetailScreenState();
}

class _MangasDetailScreenState extends State<MangasDetailScreen> {
  int selectedTab = 0;

  List<Movie> educationMovies = [

    Movie(title: "General Education", imageUrl: "assets/images/education1.jpg", tag: "NEW EPISODE"),
    Movie(title: "Great Debaters", imageUrl: "assets/images/education2.webp", tag: "NEW EPISODE"),
    Movie(title: "School Life", imageUrl: "assets/images/education3.webp", tag: "NEW SEASON"),
    Movie(title: "All Together Now", imageUrl: "assets/images/education4.jpg", tag: "NEW MOVIE"),
    Movie(title: "Bad Education", imageUrl: "assets/images/education5.jpg", tag: "NEW MOVIE"),

    Movie(title: "Sanditon", imageUrl: "assets/images/historical1.webp", tag: "NEW EPISODE"),
    Movie(title: "Emperior Of Paris", imageUrl: "assets/images/his2.jpg", tag: "NEW EPISODE"),
    Movie(title: "The Revenant", imageUrl: "assets/images/his3.avif", tag: "NEW SEASON"),
    Movie(title: "Hansan", imageUrl: "assets/images/his4.webp", tag: "NEW MOVIE"),
    Movie(title: "Train To Bosan", imageUrl: "assets/images/his5.jpg", tag: "NEW MOVIE"),


    Movie(title: "DCI Banks", imageUrl: "assets/images/crime1.jpg", tag: "NEW EPISODE"),
    Movie(title: "Unforgotten", imageUrl: "assets/images/crime2.jpg", tag: "NEW EPISODE"),
    Movie(title: "Bodyguard", imageUrl: "assets/images/crime3.jpg", tag: "NEW SEASON"),
    Movie(title: "True Detective", imageUrl: "assets/images/crime4.avif", tag: "NEW MOVIE"),
    Movie(title: "Criminal Minds", imageUrl: "assets/images/crime5.jpg", tag: "NEW MOVIE"),



    Movie(title: "Stay With Me", imageUrl: "assets/images/rom1.webp", tag: "NEW EPISODE"),
    Movie(title: "Story About You And Me", imageUrl: "assets/images/rom3.webp", tag: "NEW SEASON"),
    Movie(title: "Love Of My Life", imageUrl: "assets/images/rom4.webp", tag: "NEW MOVIE"),
    Movie(title: "Siteling Home", imageUrl: "assets/images/rom5.jpg", tag: "NEW MOVIE"),
    Movie(title: "The Next Best Thing", imageUrl: "assets/images/rom1.jpg", tag: "NEW EPISODE"),

    Movie(title: "The Lover", imageUrl: "assets/images/roma1.jpg", tag: "NEW EPISODE"),
    Movie(title: "Me Before You", imageUrl: "assets/images/mebeforeyou.jpg", tag: "NEW EPISODE"),
    Movie(title: "Follow Our Heart", imageUrl: "assets/images/roma3.jpg", tag: "NEW SEASON"),
    Movie(title: "Lovely By Surprise", imageUrl: "assets/images/roma4.jpg", tag: "NEW MOVIE"),
    Movie(title: "You Are My Love", imageUrl: "assets/images/roma5.jpg", tag: "NEW MOVIE"),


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
    Movie(title: "General Education", imageUrl: "assets/images/education1.jpg", tag: "NEW EPISODE"),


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
          Icon(Icons.cast, color: Colors.white),
          SizedBox(width: 16),
          GestureDetector(
              onTap: (){
                _shareContent();
              },
              child: Icon(Icons.share, color: Colors.white)),
          SizedBox(width: 16),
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  children: [
                    Icon(Icons.workspace_premium, color: Colors.amber),
                    SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: (){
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
                        },
                        child: Text(
                          "Join Us For More Features",
                          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(
                  child: GestureDetector(
                    onTap: (){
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
                    },
                    child: Text(
                      "Watch with Us\nCreate Your Account For Upload Content",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16.0, top: 4),
              child: Text(
                "Terms apply",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),

            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child:Padding(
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
                      Navigator.push(context, MaterialPageRoute(builder: (context) => MangaNewsScreen()));
                    }),
                    _actionButton(Icons.thumb_up_off_alt, "Like", _toggleLike, iconColor: isLiked ? Colors.red : Colors.white),
                    _actionButton(Icons.thumb_down_off_alt, "Not for me", _toggleNotForMe, iconColor: isNotForMe ? Colors.black : Colors.white),
                    _actionButton(Icons.share, "Share", _shareContent),
                  ],
                ),
              ),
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

            // Genres
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Comedy  •  Drama",
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 10),

            // IMDb, Duration, Year
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "IMDb 6.5   2h 59min   2023",
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),

            SizedBox(height: 10),

            // Badges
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

            // Languages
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

            // Tabs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _tabItem("Seasons (8)", 0),
                  _tabItem("Explore", 1),
                  _tabItem("More details", 2),
                ],
              ),
            ),
            Divider(color: Colors.grey),

            if (selectedTab == 0) _buildSeasonsSection(),
            if (selectedTab == 1) _educationMoviesList(),
            if (selectedTab == 2) _buildDetailsSection(),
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
  Widget _buildSeasonsSection() {
    List<Map<String, String>> episodes = [
      {"title": "Season 1", "subtitle": "Head On"},
      {"title": "Season 2", "subtitle": "Kohima Calling"},
      {"title": "Season 3", "subtitle": "Four Murders And A Funeral"},
      {"title": "Season 4", "subtitle": "Missed Call"},
      {"title": "Season 5", "subtitle": "Off Balance"},
      {"title": "Season 6", "subtitle": "Ghosts of the Past"},
    ];

    return Column(
      children: episodes
          .map(
            (e) => ListTile(
          title: Text(e["title"]!, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          subtitle: Text(e["subtitle"]!, style: TextStyle(color: Colors.white70)),
        ),
      )
          .toList(),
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
        mainAxisSpacing: 12, // Spacing between rows
        childAspectRatio: 0.7, // Adjust the ratio to fit the cards properly
      ),
      itemCount: educationMovies.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            if(index == educationMovies.length - 1)
              SizedBox(height : 5),
            DramasWidgetExplore(moviesClass: educationMovies[index]),
          ],
        );
      },
    );
  }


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
