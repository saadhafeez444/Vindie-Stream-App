import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../model/movies_model_class.dart';
import '../../widgets/action_button.dart';
import '../../widgets/watch_list.dart';
import '../specific_channel_page/specific_channel_page.dart' hide Movie;


class ContentDetailInfoScreen extends StatefulWidget {
  final Movie movie;



  const ContentDetailInfoScreen({Key? key, required this.movie}) : super(key: key);

  @override
  _ContentDetailInfoScreenState createState() => _ContentDetailInfoScreenState();
}

class _ContentDetailInfoScreenState extends State<ContentDetailInfoScreen> {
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



  @override
  void initState() {
    super.initState();
    final videoId = extractYoutubeId(widget.movie.youtubeVideoId);
    _controller = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );
    _loadSubscriptionStatus();
  }
  bool isSubscribed = false;
  bool isPlaying = false;
  int selectedTabIndex = 0;
  Future<void> _loadSubscriptionStatus() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isSubscribed = prefs.getBool(widget.movie.title) ?? false;
    });
  }

  Future<void> _toggleSubscription() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isSubscribed = !isSubscribed;
      prefs.setBool(widget.movie.title, isSubscribed);
    });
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


  Widget _buildTabContent() {
    switch (selectedTabIndex) {
      case 0:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ListTile(
                title: Text("Title" , style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),),
                subtitle: Text(widget.movie.title),
              ),
              SizedBox(height: 10,),
              ListTile(
                title: Text("Description" ,  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(widget.movie.introduction),
              ),
              const SizedBox(height: 10),
              ListTile(
                title: const Text('Cast' ,  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(widget.movie.cast.join(', ')),
              ),
              const SizedBox(height: 10),
              ListTile(
                title: const Text('Director' ,  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(widget.movie.director),
              ),
              const SizedBox(height: 10),
              ListTile(
                title: const Text('Writer' ,  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(widget.movie.writer),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    alignment:  WrapAlignment.start,
                    spacing: 10,
                    children: [
                      Chip(label: Text('IMDb: ${widget.movie.imdbRating}'),
                        backgroundColor: Color(0xffE3E4F1),
                      ),
                      Chip(label: Text('Duration: ${widget.movie.duration}'),
                        backgroundColor: Color(0xffE3E4F1),
                      ),
                      Chip(label: Text('Release: ${widget.movie.releaseDate}'),


                        backgroundColor: Color(0xffE3E4F1),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Genres' , style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.movie.genres),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Languages', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.movie.languages),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Subtitles', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.movie.subtitles),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Tags' , style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.movie.tags),
              ),
            ],
          ),
        );

      case 1:
        return Column(
          children: widget.movie.trailers
              .map((url) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: YoutubePlayer(
              controller: YoutubePlayerController(
                initialVideoId: extractYoutubeId(url),
                flags: const YoutubePlayerFlags(autoPlay: false),
              ),
              showVideoProgressIndicator: true,
            ),
          ))
              .toList(),
        );
      case 2:
        return ListView.builder(
          physics: const NeverScrollableScrollPhysics(), // prevent nested scroll conflicts
          shrinkWrap: true, // make ListView fit the content
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: widget.movie.seasons.length,
          itemBuilder: (context, index) {
            final videoUrl = widget.movie.seasons[index];
            final videoId = extractYoutubeId(videoUrl);

            final episodeTitles = [
              'S1.E1 • God U.',
              'S1.E2 • First Day',
              'S1.E3 • #ThinkBrink',
              'S1.E4 • The Whole Truth',
              'S1.E5 • Welcome to the Monster Club',
            ];

            return MovieCard(
              title: episodeTitles.length > index ? episodeTitles[index] : 'Episode ${index + 1}',
              duration: '46 mins',
              videoId: videoId,
              thumbnailUrl: 'https://img.youtube.com/vi/$videoId/0.jpg',
              onTap: () => _playVideo(videoUrl),
            );
          },
        );




      default:
        return Container();
    }
  }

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
                // Center(
                //   child: ToggleButtons(
                //     isSelected: List.generate(3, (index) => index == selectedTabIndex),
                //     onPressed: (index) {
                //       setState(() {
                //         selectedTabIndex = index;
                //
                //
                //       });
                //     },
                //     children:  [
                //       Padding(
                //         padding: EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                //         child: Column(
                //           mainAxisAlignment: MainAxisAlignment.center,
                //           children: [
                //             Image.asset("assets/images/info-circle.png" , width: 24, height: 24,),
                //             SizedBox(height: 5,),
                //             Text('Info'),
                //           ],
                //         ),
                //       ),
                //       Padding(
                //         padding: EdgeInsets.symmetric(horizontal: 16),
                //         child: Column(
                //           mainAxisAlignment: MainAxisAlignment.center,
                //           children: [
                //             Image.asset("assets/images/video-circle.png" , width: 24, height: 24,),
                //             SizedBox(height: 5,),
                //             Text('Trailer'),
                //           ],
                //         ),
                //       ),
                //       Padding(
                //         padding: EdgeInsets.symmetric(horizontal: 16),
                //         child: Column(
                //           mainAxisAlignment: MainAxisAlignment.center,
                //           children: [
                //             Image.asset("assets/images/season.png" , width: 24, height: 24,),
                //             SizedBox(height: 5,),
                //             Text('Movie'),
                //           ],
                //         ),
                //       ),
                //
                //     ],
                //   ),
                // ),
                buildToggleButtons(),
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
                            GestureDetector(
                                onTap: (){
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => SpecificChannelPage(
                                    // channelName: 'Vindie Stream',
                                    // channelImg: 'assets/images/Logo2.png',
                                    creatorId: "",
                                  )));
                                },

                                child: Image.asset('assets/images/Logo2.png', height: 50, width: 50,)),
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
                            CustomActionButton(text: isSubscribed ?  'Subscribe' : 'Subscribe' ,
                              onPressed: _toggleSubscription,
                              width: MediaQuery.of(context).size.width * 0.33,
                              backgroundColor: isSubscribed ? Color(0xff7379BA) : Colors.red,

                              height: 50,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Center(child: Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                //   child: WatchlistActions(
                //
                //   ),
                // )),
                const SizedBox(height: 10),

                const SizedBox(height: 10),
                _buildTabContent(),
                const SizedBox(height: 7),

              ],
            ),
          ),
        );
      },
    );
  }
  Widget buildToggleButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: List.generate(3, (index) {
            final isSelected = selectedTabIndex == index;
            final iconPaths = [
              "assets/images/info-circle.png",
              "assets/images/video-circle.png",
              "assets/images/season.png",
            ];
            final labels = ["Info", "Trailer", "Movie"];

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTabIndex = index;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xffEBEBF5) : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(iconPaths[index], width: 24, height: 24),
                      const SizedBox(height: 5),
                      Text(
                        labels[index],
                        style: TextStyle(
                          color: isSelected ? Colors.black : Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

}

class MovieCard extends StatelessWidget {
  final String title;
  final String duration;
  final String videoId;
  final VoidCallback onTap;
  final String thumbnailUrl;

  const MovieCard({
    required this.title,
    required this.duration,
    required this.videoId,
    required this.onTap,
    required this.thumbnailUrl,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(

          color: Color(0xffEBEBF5),
          // borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                Image.network(

                  thumbnailUrl,
                  width: MediaQuery.of(context).size.width * 0.4,
                  height: 120,
                  fit: BoxFit.fill,
                ),
                Positioned.fill(
                  child: Center(
                    child: Icon(
                      Icons.play_circle_fill,
                      color: Colors.white.withOpacity(0.9),
                      size: 36,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      duration,
                      style: const TextStyle(color: Colors.grey),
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

