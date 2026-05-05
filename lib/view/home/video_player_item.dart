import '../../common_functions/common_imports.dart';

class VideoPlayerItem extends StatefulWidget {
  final String videourl;
  final String thumbnail;
  // ignore: use_key_in_widget_constructors
  const VideoPlayerItem(this.videourl, this.thumbnail);
  @override
  _VideoPlayerItemState createState() => _VideoPlayerItemState();
}

class _VideoPlayerItemState extends State<VideoPlayerItem> {
  late VideoPlayerController videoPlayerController;
  bool _isLoading = true;
  @override
  void initState() {
    super.initState();
    print("---videourl--${widget.videourl}");
    videoPlayerController = VideoPlayerController.network(widget.videourl)
      ..initialize().then((_) {
        setState(() {
          _isLoading = false;
        });
        videoPlayerController.play();
        videoPlayerController.setLooping(true);
        videoPlayerController.setVolume(1.0);
      }).catchError((error) {
        // Handle errors here
        setState(() {
          _isLoading = false;
        });
      });
  }

  @override
  void dispose() {
    super.dispose();
    videoPlayerController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: _isLoading
            ? Image.network(
                // Show the thumbnail when loading
                widget.thumbnail,
                fit: BoxFit.cover,
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
              ) // Show loading spinner
            : videoPlayerController.value.isInitialized
                ? AspectRatio(
                    aspectRatio: videoPlayerController.value.aspectRatio,
                    child: VideoPlayer(videoPlayerController),
                  )
                : Stack(
                    children: [
                      Image.network(
                        // Show the thumbnail when loading
                        widget.thumbnail,
                        fit: BoxFit.cover,
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                      ),
                      const Center(child: CircularProgressIndicator()),
                    ],
                  ) // Display error message
        );
  }
}
