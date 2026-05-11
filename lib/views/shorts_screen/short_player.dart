import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

// class ShortPlayer extends StatefulWidget {
//   final String videoUrl;
//   const ShortPlayer({Key? key, required this.videoUrl}) : super(key: key);
//
//   @override
//   _ShortPlayerState createState() => _ShortPlayerState();
// }
//
// class _ShortPlayerState extends State<ShortPlayer> {
//   VideoPlayerController? _controller;
//   ChewieController? _chewieController;
//   YoutubePlayerController? _ytController;
//   bool _isYouTube = false;
//
//   @override
//   void initState() {
//     super.initState();
//     final lower = widget.videoUrl.toLowerCase();
//
//     if (YoutubePlayer.convertUrlToId(widget.videoUrl) != null) {
//       _isYouTube = true;
//       _ytController = YoutubePlayerController(
//           initialVideoId: YoutubePlayer.convertUrlToId(widget.videoUrl)!,
//           flags: YoutubePlayerFlags(autoPlay: true, mute: false));
//     } else {
//       _controller = VideoPlayerController.network(widget.videoUrl)
//         ..initialize().then((_) {
//           setState(() {});
//         })
//         ..setLooping(true)
//         ..play();
//
//       _chewieController = ChewieController(
//         videoPlayerController: _controller!,
//         autoPlay: true,
//         looping: true,
//         showControls: false,
//         allowPlaybackSpeedChanging: false,
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return _isYouTube
//         ? YoutubePlayerBuilder(
//       player: YoutubePlayer(controller: _ytController!),
//       builder: (_, player) => Container(child: player),
//
//     )
//         : (_controller != null && _controller!.value.isInitialized)
//         ? Chewie(controller: _chewieController!)
//         : Center(child: CircularProgressIndicator());
//   }
//
//   @override
//   void dispose() {
//     _ytController?.dispose();
//     _chewieController?.dispose();
//     _controller?.dispose();
//     super.dispose();
//   }
// }
class ShortPlayer extends StatefulWidget {
  final String videoUrl;
  final bool isPlaying;

  const ShortPlayer({Key? key, required this.videoUrl, required this.isPlaying})
      : super(key: key);

  @override
  _ShortPlayerState createState() => _ShortPlayerState();
}

class _ShortPlayerState extends State<ShortPlayer> {
  VideoPlayerController? _controller;
  ChewieController? _chewieController;
  YoutubePlayerController? _ytController;
  bool _isYouTube = false;

  @override
  void initState() {
    super.initState();

    if (YoutubePlayer.convertUrlToId(widget.videoUrl) != null) {
      _isYouTube = true;
      _ytController = YoutubePlayerController(
        initialVideoId: YoutubePlayer.convertUrlToId(widget.videoUrl)!,
        flags: YoutubePlayerFlags(autoPlay: widget.isPlaying, mute: false),
      );
    } else {
      _controller = VideoPlayerController.network(widget.videoUrl)
        ..initialize().then((_) {
          setState(() {});
          if (widget.isPlaying) _controller?.play();
        })
        ..setLooping(true);

      _chewieController = ChewieController(
        videoPlayerController: _controller!,
        autoPlay: widget.isPlaying,
        looping: true,
        showControls: false,
        allowPlaybackSpeedChanging: false,
      );
    }
  }

  //didUpdateWidget lifecycle method hy flutter mai or us time call hota hy jb parent widget
  // rebuild hota hy ya new parameters ko receive krta hy


  //ye method us time triggered hoga jb flutter detect kry ga k parent rebuilt kr rha
  //hy us ShortPlayer widgets ko with new parameters


  @override
  void didUpdateWidget(covariant ShortPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.isPlaying != widget.isPlaying) {
      if (_isYouTube) {
        if (widget.isPlaying) {
          _ytController?.play();
        } else {
          _ytController?.pause();
        }

      } else {
        if (widget.isPlaying) {
          _controller?.play();
        } else {
          _controller?.pause();
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return _isYouTube
        ? YoutubePlayerBuilder(
      player: YoutubePlayer(controller: _ytController!),
      builder: (_, player) => Container(child: player),
    )
        : (_controller != null && _controller!.value.isInitialized)
        ? Chewie(controller: _chewieController!)
        : Center(child: CircularProgressIndicator());
  }

  @override
  void dispose() {
    if (_isYouTube) {
      _ytController?.pause();
    } else {
      _controller?.pause();
    }
    _ytController?.dispose();
    _chewieController?.dispose();
    _controller?.dispose();
    super.dispose();
  }
}
