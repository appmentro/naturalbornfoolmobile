import 'package:flutter/cupertino.dart';
import '../../constants/strings/message.dart';
import '../../widget/profile/profile_rotating_widget.dart';
import '../../widget/profile/profile_widget.dart';
import 'Deletevideo.dart';
import 'comments_page.dart';
import '../../common_functions/common_imports.dart';

class SingleVideoPage extends StatefulWidget {
  const SingleVideoPage({Key? key}) : super(key: key);

  @override
  _SingleVideoPageState createState() => _SingleVideoPageState();
}

final VideoService _videoService = VideoService();
String _status = 'Select a video to upload';

class _SingleVideoPageState extends State<SingleVideoPage> {
  final String vid = Get.parameters[NMParameters.vid].toString();

  bool isLoading = true;
  String uid = '';
  late DocumentSnapshot data;

  @override
  void initState() {
    getValues();
    super.initState();
  }

  getValues() async {
    setState(() {
      isLoading = true;
    });
    data = await videoscollection.doc(vid).get();
    setState(() {
      isLoading = false;
    });
  }

  Future<void> _deleteVideo(String uid) async {
    String videoId = uid;
    try {
      await _videoService.deleteVideo(videoId);
      setState(() {
        _status = 'Video deleted successfully';
      });
    } catch (e) {
      setState(() {
        _status = 'Error deleting video: $e';
      });
    }
  }

  Future<void> deleteVideo(String uid) async {
    try {
      DocumentSnapshot doc =
          await FirebaseFirestore.instance.collection(NMParameters.videos).doc(uid).get();
      if (doc.exists) {
        await FirebaseFirestore.instance.collection(NMParameters.videos).doc(uid).delete();
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => const HomePage()));
        NMALertMessaging.showSnackBarSuceesMessage(
            context, NSMessageStrings.videodeletedsuccessfully, 2);
      } else {
        print('No such document!');
      }
    } catch (e) {
      print('Failed to delete video: $e');
    }
  }

  void showDeleteConfirmationDialog(BuildContext context, String videoId) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Video'),
          content: const Text('Are you sure you want to delete this video?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                deleteVideo(videoId);
                _deleteVideo(uid);
                // Navigator.of(context).pop();
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  buildrotatingprofile(String url) {
    return SizedBox(
      width: 60,
      height: 60,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              gradient: LinearGradient(
                colors: [Colors.grey.shade800, Colors.grey.shade700],
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Image(
                image: NetworkImage(url),
                fit: BoxFit.cover,
              ),
            ),
          )
        ],
      ),
    );
  }

  likevideo(String id) async {
    String uid = FirebaseAuth.instance.currentUser!.uid;
    DocumentSnapshot doc = await videoscollection.doc(id).get();
    if ((doc.data() as dynamic)[NMParameters.likes].contains(uid)) {
      videoscollection.doc(id).update({
        NMParameters.likes: FieldValue.arrayRemove([uid])
      });
    } else {
      videoscollection.doc(id).update({
        NMParameters.likes: FieldValue.arrayUnion([uid])
      });
    }
  }

  sharevideo(String video, String id) async {
    // await Share.file('Natural Born Fool', 'Video.mp4', bytes, 'video/mp4');
    Share.share(video);
    DocumentSnapshot doc = await videoscollection.doc(id).get();
    videoscollection
        .doc(id)
        .update({NMParameters.sharecount: (doc.data() as dynamic)[NMParameters.sharecount] + 1});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: (isLoading)
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Stack(
              children: [
                VideoPlayerItem((data.data() as dynamic)[NMParameters.videourl],
                    (data.data() as dynamic)[NMParameters.previewimage]),
                // down captions, author , song name
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // top section
                    Padding(
                      padding: const EdgeInsets.only(top: 40, left: 20),
                      child: InkWell(
                        onTap: () {
                          Get.back();
                        },
                        borderRadius: BorderRadius.circular(25),
                        child: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Center(
                            child: InkWell(
                              onTap: () {
                                Get.back();
                              },
                              child: const Icon(
                                CupertinoIcons.back,
                                color: Colors.purple,
                                size: 25,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    // middle section
                    Expanded(
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // down captions, author , song name
                          Expanded(
                            child: Container(
                              height: 100,
                              padding: const EdgeInsets.only(left: 20),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                 /* Text(
                                      ((data.data() as dynamic)[NMParameters.userName] != null)
                                          ? (data.data() as dynamic)[NMParameters.userName] ?? "sdd"
                                          : "No Name",
                                      style: mystyle(15, Colors.white, FontWeight.bold)),*/

                                      Row(
                                    children: [
                                      const Icon(
                                        CupertinoIcons.person,
                                        size: 15,
                                        color: Colors.white,
                                      ),
                                      Text(
                                        " " + (data.data() as dynamic)[NMParameters.comedianname],
                                        style: mystyle(15, Colors.white, FontWeight.bold),
                                      )
                                    ],
                                  ),

                                  Text(
                                    (data.data() as dynamic)[NMParameters.description] ?? " sssd",
                                    style: mystyle(15, Colors.white, FontWeight.bold),
                                    maxLines: 2,
                                  ),
                                  
                                ],
                              ),
                            ),
                          ),
                          // right section
                          Container(
                            margin: EdgeInsets.only(top: MediaQuery.of(context).size.height / 12),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                NProfileIcon(
                                  onPressed: () {
                                    Get.to(ProfilePage(uid));
                                  },
                                  url: ((data.data() as dynamic)[NMParameters.profilepic] != null)
                                      ? (data.data() as dynamic)[NMParameters.profilepic]
                                      : NMParameters.defalutUserProfilePic,
                                  uid: (data.data() as dynamic)[NMParameters.uid],
                                ),
                                Column(
                                  children: [
                                    InkWell(
                                      onTap: () =>
                                          likevideo((data.data() as dynamic)[NMParameters.id]),
                                      child: Icon(
                                        Icons.favorite,
                                        size: 40,
                                        color: (data.data() as dynamic)[NMParameters.likes]
                                                .contains(FirebaseAuth.instance.currentUser!.uid)
                                            ? Colors.red
                                            : Colors.white,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 7,
                                    ),
                                    Text(
                                      (data.data() as dynamic)[NMParameters.likes]
                                          .length
                                          .toString(),
                                      style: mystyle(18, Colors.white),
                                    )
                                  ],
                                ),
                                Column(
                                  children: [
                                    InkWell(
                                      onTap: () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => CommentsPage(
                                            (data.data() as dynamic)[NMParameters.id],
                                            (data.data() as dynamic)[NMParameters.uid],
                                          ),
                                        ),
                                      ),
                                      child:
                                          const Icon(Icons.comment, size: 40, color: Colors.white),
                                    ),
                                    const SizedBox(
                                      height: 7,
                                    ),
                                    Text(
                                      (data.data() as dynamic)[NMParameters.commentcount]
                                          .toString(),
                                      style: mystyle(18, Colors.white),
                                    )
                                  ],
                                ),
                                Column(
                                  children: [
                                    InkWell(
                                      onTap: () => sharevideo(
                                          (data.data() as dynamic)[NMParameters.videourl],
                                          (data.data() as dynamic)[NMParameters.id]),
                                      child: const Icon(Icons.reply, size: 40, color: Colors.white),
                                    ),
                                    const SizedBox(
                                      height: 7,
                                    ),
                                    Text(
                                      (data.data() as dynamic)[NMParameters.sharecount].toString(),
                                      style: mystyle(18, Colors.white),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  // height: 70,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 0.0, right: 20.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        PopupMenuButton(
                                          icon: const Icon(
                                            Icons.more_vert_outlined,
                                            color: Colors.white,
                                            size: 40,
                                          ),
                                          itemBuilder: (context) => [
                                            const PopupMenuItem<int>(
                                              value: 0,
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.delete_rounded,
                                                    size: 25,
                                                  ),
                                                  Text(
                                                    "Delete Content",
                                                    style: TextStyle(color: Colors.black),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                          onSelected: (item) => {
                                            showDeleteConfirmationDialog(
                                                context, (data.data() as dynamic)[NMParameters.id])
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                CircleAnimation(
                                    NRotatingProfileIcon(
                                      url: ((data.data() as dynamic)[NMParameters.profilepic] !=
                                              null)
                                          ? (data.data() as dynamic)[NMParameters.profilepic]
                                          : NMParameters.defalutUserProfilePic,
                                    ),
                                    widget)
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ],
            ),
    );
  }
}
