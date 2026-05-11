import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vindie_stream/views/movies_api_screen/movies_api_screen.dart';
import '../../widgets/action_button.dart';
import '../../widgets/watch_list.dart';
import '../specific_channel_page/specific_channel_page.dart';


class MovieDetailScreen extends StatefulWidget {
  final Movie movie;



  const MovieDetailScreen({Key? key, required this.movie}) : super(key: key);

  @override
  _MovieDetailScreenState createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {

  bool _isSubscribed = false;
  String? _creatorId;
  bool _isLoading = false;
  String _message = '';

  late YoutubePlayerController _controller;
  String currentVideoId = ''; // default or from widget.movie.youtubeVideoId

  String extractYoutubeId(String url) {
    RegExp regExp = RegExp(
      r'^.*(?:(?:youtu\.be\/|v\/|vi\/|u\/\w\/|embed\/)|(?:(?:watch)?\?v(?:i)?=|\&v(?:i)?=))([^#\&\?]*).*',
      caseSensitive: false,
    );
    Match? match = regExp.firstMatch(url);
    return match != null && match.group(1) != null ? match.group(1)! : url;
  }

  void _playVideo(String videoUrl) {
    final videoId = extractYoutubeId(videoUrl);

    if (_controller.value.isReady) {
      _controller.load(videoId);
      _controller.play();
    } else {

      _controller.addListener(() {
        if (_controller.value.isReady) {
          _controller.load(videoId);
          _controller.play();
        }
      });
    }

    setState(() {
      isPlaying = true;
    });
  }



  bool isSubscribed = false;
  bool isPlaying = false;
  int selectedTabIndex = 0;



  // Fetches the creator ID from shared preferences
  Future<void> _getCreatorId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // Assuming the _id from the login response is saved as 'creatorId'
      _creatorId = prefs.getString('creatorId');
      // In a real app, you would also check the subscription status here.
      // For now, we default to false.
    });
  }

  Future<void> _loadSubscriptionStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final creatorId = prefs.getString('creatorId');

    if (creatorId != null) {
      // Check if the subscription status for this specific creator is saved
      final isSubscribed = prefs.getBool('isSubscribed_$creatorId') ?? false;

      setState(() {
        _creatorId = creatorId;
        _isSubscribed = isSubscribed;
      });
    }
  }

  // Function to handle the subscription toggle API call
  Future<void> _toggleSubscription() async {
    if (_creatorId == null) {
      setState(() {
        _message = 'Creator ID not found. Cannot toggle subscription.';
      });
      return;
    }

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {
      setState(() {
        _message = 'Authentication token not found. Please log in again.';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _message = '';
    });

    try {
      final response = await http.post(
        Uri.parse('https://backend-vindie-stream.onrender.com/api/v1/users/toggle-subscription'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'creatorId': _creatorId}),
      );

      print('Toggle Subscription Response Status Code: ${response.statusCode}');
      print('Toggle Subscription Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final newIsSubscribed = responseBody['message'].contains('unsubscribed') ? false : true;

        // Save the new subscription status to SharedPreferences
        await prefs.setBool('isSubscribed_$_creatorId', newIsSubscribed);

        setState(() {
          _isSubscribed = newIsSubscribed;
          _message = responseBody['message'];
        });
      } else {
        final responseBody = jsonDecode(response.body);
        setState(() {
          _message = 'Failed to toggle subscription: ${responseBody['message']}';
        });
      }
    } catch (e) {
      setState(() {
        _message = 'An error occurred while toggling subscription: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }




  void _togglePlayPause() {
    setState(() {
      if (isPlaying) {
        _controller.pause();
      } else {
        _controller.play();
      }
      isPlaying = !isPlaying;
    });
  }

  //
  // Widget _buildTabContent() {
  //   switch (selectedTabIndex) {
  //     case 0:
  //       return Padding(
  //         padding: const EdgeInsets.symmetric(horizontal: 8.0),
  //         child: Column(
  //           mainAxisAlignment: MainAxisAlignment.start,
  //           children: [
  //             ListTile(
  //               title: Text("Title" , style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),),
  //               subtitle: Text(widget.movie.title),
  //             ),
  //             SizedBox(height: 10,),
  //             ListTile(
  //               title: Text("Description" ,  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
  //               subtitle: Text(widget.movie.title),
  //             ),
  //             const SizedBox(height: 10),
  //             ListTile(
  //               title: const Text('Cast' ,  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
  //               subtitle: Text(widget.movie.title),
  //             ),
  //             const SizedBox(height: 10),
  //             ListTile(
  //               title: const Text('Director' ,  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
  //               subtitle: Text(widget.movie.title),
  //             ),
  //             const SizedBox(height: 10),
  //             ListTile(
  //               title: const Text('Writer' ,  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
  //               subtitle: Text(widget.movie.title),
  //             ),
  //             Padding(
  //               padding: const EdgeInsets.all(8.0),
  //               child: SizedBox(
  //                 width: double.infinity,
  //                 child: Wrap(
  //                   alignment:  WrapAlignment.start,
  //                   spacing: 10,
  //                   children: [
  //                     // Chip(label: Text('IMDb: ${widget.movie.imdbRating}'),
  //                     //   backgroundColor: Color(0xffE3E4F1),
  //                     // ),
  //                     // Chip(label: Text('Duration: ${widget.movie.duration}'),
  //                     //   backgroundColor: Color(0xffE3E4F1),
  //                     // ),
  //                     // Chip(label: Text('Release: ${widget.movie.releaseDate}'),
  //                     //
  //                     //
  //                     //   backgroundColor: Color(0xffE3E4F1),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             ),
  //             Padding(
  //               padding: const EdgeInsets.all(8.0),
  //               child: Align(
  //                   alignment: Alignment.centerLeft,
  //                   child: Text('Genres' , style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
  //             ),
  //             Padding(
  //               padding: const EdgeInsets.symmetric(horizontal: 8.0),
  //               child: _buildChoiceChips(widget.movie.genres),
  //             ),
  //             Padding(
  //               padding: const EdgeInsets.all(8.0),
  //               child: Align(
  //                   alignment: Alignment.centerLeft,
  //                   child: Text('Languages', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
  //             ),
  //             // Padding(
  //             //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
  //             //   child: _buildChoiceChips(widget.movie.languages),
  //             // ),
  //             // Padding(
  //             //   padding: const EdgeInsets.all(8.0),
  //             //   child: Align(
  //             //       alignment: Alignment.centerLeft,
  //             //       child: Text('Subtitles', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
  //             // ),
  //             // Padding(
  //             //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
  //             //   child: _buildChoiceChips(widget.movie.subtitles),
  //             // ),
  //             // Padding(
  //             //   padding: const EdgeInsets.all(8.0),
  //             //   child: Align(
  //             //       alignment: Alignment.centerLeft,
  //             //       child: Text('Tags' , style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
  //             // ),
  //             // Padding(
  //             //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
  //             //   child: _buildChoiceChips(widget.movie.tags),
  //             // ),
  //           ],
  //         ),
  //       );
  //
  //     case 1:
  //       return Column(
  //         children: widget.movie.
  //             .map((url) => Padding(
  //           padding: const EdgeInsets.symmetric(vertical: 8.0),
  //           child: YoutubePlayer(
  //             controller: YoutubePlayerController(
  //               initialVideoId: extractYoutubeId(url),
  //               flags: const YoutubePlayerFlags(autoPlay: false),
  //             ),
  //             showVideoProgressIndicator: true,
  //           ),
  //         ))
  //             .toList(),
  //       );
  //     case 2:
  //       return SizedBox(
  //         height: 160,
  //         child: ListView.builder(
  //           scrollDirection: Axis.horizontal,
  //           itemCount: widget.movie.seasons.length,
  //           itemBuilder: (context, index) {
  //             final videoUrl = widget.movie.seasons[index];
  //             final videoId = extractYoutubeId(videoUrl);
  //             return SeasonCard(
  //               seasonNumber: index + 1,
  //               videoId: videoId,
  //               onTap: () => _playVideo(videoUrl),
  //             );
  //           },
  //         ),
  //       );
  //
  //     case 3:
  //       return GridView.builder(
  //         shrinkWrap: true,
  //         physics: const NeverScrollableScrollPhysics(),
  //         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //           crossAxisCount: 3,
  //           childAspectRatio: 0.7,
  //         ),
  //         itemCount: widget.movie.episodes.length,
  //         itemBuilder: (context, index) {
  //           final videoUrl = widget.movie.episodes[index];
  //           final videoId = extractYoutubeId(videoUrl);
  //           return EpisodeCard(
  //             episodeNumber: index + 1,
  //             videoId: videoId,
  //             onTap: () => _playVideo(videoUrl),
  //           );
  //         },
  //       );
  //
  //     default:
  //       return Container();
  //   }
  // }


  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildChoiceChips(List<String> options) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.start,
        spacing: 8.0,
        children: options
            .map((option) => ChoiceChip(
          backgroundColor: Color(0xffE3E4F1),
          label: Text(option),
          selected: false,
          onSelected: (_) {},
        ))
            .toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayerBuilder(
        player: YoutubePlayer(
          controller: _controller,
          showVideoProgressIndicator: true,
        ),
      builder: (context, player) {
        return Scaffold(
          backgroundColor : Colors.white,
          appBar: AppBar(

            title: Text(widget.movie.title ,style: TextStyle(color:  Colors.black,

          fontWeight: FontWeight.bold,
          ),),
          backgroundColor: Colors.white,

          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                player,

                   SizedBox(height: 10),
                Center(
                  child: CustomActionButton(
                    text: isPlaying ? "Pause" : "Play Now",
                    width: MediaQuery.of(context).size.width * 0.91,
                    iconAssetPath: isPlaying
                        ? 'assets/images/pause.png'
                        : 'assets/images/play.png',
                    onPressed: _togglePlayPause,
                  ),
                ),
             SizedBox(height: 15,),
                Center(
                  child: ToggleButtons(
                    isSelected: List.generate(4, (index) => index == selectedTabIndex),
                    onPressed: (index) {
                      setState(() {
                        selectedTabIndex = index;


                      });
                    },
                    children:  [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/images/info-circle.png" , width: 24, height: 24,),
                            SizedBox(height: 5,),
                            Text('Info'),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/images/video-circle.png" , width: 24, height: 24,),
                            SizedBox(height: 5,),
                            Text('Trailer'),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/images/season.png" , width: 24, height: 24,),
                            SizedBox(height: 5,),
                            Text('Seasons'),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/images/episodes.png" , width: 24, height: 24,),
                            SizedBox(height: 5,),
                            Text('Episodes'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => SpecificChannelPage(
                        // channelName: 'Vindie Stream',
                        // channelImg: 'assets/images/Logo2.png',
                        creatorId: "",

                      )));
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Image.asset('assets/images/Logo2.png', height: 50, width: 50,),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Vindie Stream'),
                                const SizedBox(height: 3),
                                const Text('965K'),
                              ],
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            CustomActionButton(

                              text: _isSubscribed ? 'Unsubscribe' : 'Subscribe',
                              onPressed: _toggleSubscription,
                              width: MediaQuery.of(context).size.width * 0.37,
                              backgroundColor: isSubscribed ? Color(0xff7379BA) : Colors.red,

                              height: 50,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                if (_message.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      _message,
                      style: TextStyle(
                        color: _message.contains('success') ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                const SizedBox(height: 10),

                // Center(child: Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                //   child: WatchlistActions(),
                // )),
                const SizedBox(height: 10),

                const SizedBox(height: 10),
                // _buildTabContent(),
                const SizedBox(height: 7),

              ],
            ),
          ),
        );
      },
    );
  }
}








class EpisodeCard extends StatelessWidget {
  final int episodeNumber;
  final String videoId;
  final VoidCallback onTap;

  const EpisodeCard(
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
                        height: 100,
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
                  ],
                ),
              ),
            ),
            Text('Episode $episodeNumber'),
          ],
        ),
      ),
    );
  }
}



class SeasonCard extends StatelessWidget {
  final int seasonNumber;
  final String videoId;
  final VoidCallback onTap;

  const SeasonCard({required this.seasonNumber, required this.videoId, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  'https://img.youtube.com/vi/$videoId/0.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Text('Season $seasonNumber'),
          ],
        ),
      ),
    );
  }
}
