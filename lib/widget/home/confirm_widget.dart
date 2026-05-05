// import 'dart:async';
// import 'dart:convert';
// import 'dart:developer';
// import 'dart:io';
// import 'dart:typed_data';

// // ignore: library_prefixes
// import 'package:dio/dio.dart' as Sdio;
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:percent_indicator/percent_indicator.dart';
// import 'package:random_string/random_string.dart';
// import 'package:uuid/uuid.dart';

// import 'package:image_picker/image_picker.dart';
// import 'package:video_compress/video_compress.dart';
// import 'package:video_player/video_player.dart';
// import '../../variables.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:path/path.dart' as p;

// // import 'package:video_thumbnail/video_thumbnail.dart';

// class ConfirmPage extends StatefulWidget {
//   final File videofile;
//   final String videopath_astring;
//   final ImageSource imageSource;
//   const ConfirmPage(this.videofile, this.videopath_astring, this.imageSource);
//   @override
//   _ConfirmPageState createState() => _ConfirmPageState();
// }

// class _ConfirmPageState extends State<ConfirmPage> {
//   late Subscription _subscription;
//   late VideoPlayerController controller;
//   bool isPlaying = false;

//   bool isuploading = false;
//   TextEditingController comedianController = TextEditingController();
//   TextEditingController descriptionController = TextEditingController();
//   TextEditingController hashtagController = TextEditingController();
//   ValueNotifier downloadProgressNotifier = ValueNotifier(0);
//   @override
//   void initState() {
//     super.initState();
//     _subscription = VideoCompress.compressProgress$.subscribe((progress) {
//       debugPrint('progress: $progress');
//     });
//     setState(() {
//       controller = VideoPlayerController.file(widget.videofile);
//     });
//     controller.initialize();
//     controller.pause();
//     // controller.setVolume(1);
//     // controller.setLooping(true);
//     //  _startTimer();
//           //  controller = widget.controller;
//        controller.addListener(() {
//       if (controller.value.position >= controller.value.duration) {
//         setState(() {
//           isPlaying =false;
//         });
//       }
//     });
//   }

//   @override
//   void dispose() {
//     super.dispose();
//     controller.dispose();
//     _subscription.unsubscribe();
//     // _timer?.cancel();
//   }

//   compressvideo() async {
//     if (widget.imageSource == ImageSource.gallery) {
//       return widget.videofile;
//     } else {
//       MediaInfo? mediaInfo = await VideoCompress.compressVideo(
//         widget.videopath_astring,
//         quality: VideoQuality.MediumQuality,
//       );
//       return File(mediaInfo!.path.toString());
//       // return mediaInfo!.path.toString();
//     }
//   }

//   getpreviewimage() async {
//     print("${widget.videopath_astring}7777777777777777777777777777777");

//     final thumbnailFile =
//         //  _generateThumbnail(
//         //     " https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4");
//         await VideoCompress.getFileThumbnail(
//       widget.videopath_astring,
//     );
//     print("${thumbnailFile}thumbnailFilethumbnailFilethumbnailFile");
//     //  inspect(thumbnailFile);
//     return thumbnailFile;
//   }

//   uploadvideotostorage(String id) async {
//     UploadTask storageUploadTask =
//         videosfolder.child(id).putFile(await compressvideo());
//     TaskSnapshot storageTaskSnapshot =
//         await storageUploadTask.whenComplete(() {});
//     String downloadurl = await storageTaskSnapshot.ref.getDownloadURL();
//     return downloadurl;
//   }

//   sendFile(
//     String url,
//     File file,
//   ) async {
//     Sdio.Dio dio = Sdio.Dio();
//     print("${dio}diodiodiodiodiodiodiodio");
//     var formdata = Sdio.FormData();
//     print("${formdata}formdataformdataformdataformdataformdataformdata");
//     // inspect(formdata);
//     formdata.files.add(MapEntry(
//         "file",
//         await Sdio.MultipartFile.fromFile(file.path,
//             filename: p.basename(widget.videopath_astring))));
//     formdata.fields.add(const MapEntry("visibility", "public"));
//     var response = await dio.post(url,
//         data: formdata,
//         options: Sdio.Options(
//           headers: {
//             "accept": "*/*",
//             "Content-Type": "multipart/form-data",
//             "key": "TrGVpHLiKHI7WDwmdU9SdVWZ664ed6e7",
//             // "key": "qf18Xrgg6SRv5b0YdSFfyIWX65f3cee1"
//           },
//           //  onSendProgress:onSendProgress
//         ), onSendProgress: (actualBytes, int totalBytes) {
//       setState(() {
//         downloadProgressNotifier.value =
//             (actualBytes / totalBytes * 100).ceilToDouble();
//       });
//     });
//     print(
//         "${response}responseresponseresponseresponseresponseresponseresponseresponse");
//     var json = jsonDecode(response.toString());
//     print("${json}jsonjsonjsonjsonjsonjsonjsonjson");
//     var videourl = json['url'];
//     print("${videourl}videourlvideourlvideourlvideourlvideourlvideourl");
//     return videourl;
//   }

//   getVideo() async {
//     var video = widget.videofile;
//     print("${video}videovideovideovideo");
//     //upload video
//     //scenario  one - upload image as poart of formdata

//     String res2 = await sendFile("https://muse.ai/api/files/upload", video);
//     print("${res2}res2res2res2res2res2res2res2");

//     print(res2.toString());
//     return res2;
//   }

//   uploadimagetostorage(String id) async {
//     print("${id}idididididididii");
//     UploadTask storageUploadTask =
//         imagesfolder.child(id).putFile(await getpreviewimage());
//     print(
//         "${storageUploadTask}storageUploadTaskstorageUploadTaskstorageUploadTask");
//     TaskSnapshot storageTaskSnapshot =
//         await storageUploadTask.whenComplete(() {});
//     String downloadurl = await storageTaskSnapshot.ref.getDownloadURL();
//     print(
//         "${downloadurl}downloadurldownloadurldownloadurldownloadurldownloadurldownloadurl");
//     return downloadurl;
//   }

//   uploadvideo() async {
//     setState(() {
//       isuploading = true;
//     });
//     try {
//       var firebaseuseruid = FirebaseAuth.instance.currentUser!.uid;
//       print("${firebaseuseruid}000000000000000");
//       DocumentSnapshot userdoc =
//           await usercollection.doc(firebaseuseruid).get();
//       print("${userdoc}11111111111111111111111");
//       // String video = await uploadvideotostorage("Video $length");

//       String video = await getVideo();
//       bool _isUploading = true;
//       Navigator.pop(context);
//       Get.snackbar(
//         "Success!",
//         "Video uploaded successfully",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.green,
//         colorText: Colors.white,
//       );
//       print("${video}222222222222222222222222");
//       String videoid = const Uuid().v1();
//       print("${videoid}3333333333333333333333333333333333");

//       String previewimage = await uploadimagetostorage(videoid);
//       print("${previewimage}44444444444444444444");

//       videoscollection.doc(videoid).set({
//         'username': (userdoc.data() as dynamic)['userName'],
//         'uid': firebaseuseruid,
//         'profilepic': (userdoc.data() as dynamic)['profilePic'],
//         'id': videoid,
//         'likes': [],
//         'commentcount': 0,
//         'sharecount': 0,
//         'comedianname': comedianController.text,
//         'description': descriptionController.text,
//         'hashtags': (hashtagController.text).split(" "),
//         'videourl': video.split('data')[0] + "videos/video.mp4",
//         'previewimage': previewimage,
//         'isFlagged': false,
//       });
//       final hashtags = (hashtagController.text).split(" ");
//       for (var i = 0; i < hashtags.length; i++) {
//         var hashData = await hashtagcollection
//             .where("hashtag", isEqualTo: hashtags[i])
//             .get();
//         if (hashData.docs.isEmpty) {
//           var id = randomString(10);
//           hashtagcollection.doc(id).set({
//             "hashtag": hashtags[i],
//             "count": 1,
//             "id": id,
//             "description": "",
//           });
//           hashtagcollection.doc(id).collection("videoThumbnail").add(
//             {"thumbnailImage": previewimage, "videoId": videoid},
//           );
//         } else {
//           final docId = (hashData.docs[0].data() as dynamic)["id"];
//           final count = (hashData.docs[0].data() as dynamic)["count"];
//           hashtagcollection.doc(docId).update({"count": count + 1});
//           hashtagcollection.doc(docId).collection("videoThumbnail").add(
//             {"thumbnailImage": previewimage, "videoId": videoid},
//           );
//         }
//       }

//       // Navigator.pop(context);
//       // Get.snackbar(
//       //   "Success!",
//       //   "Video uploaded successfully",
//       //   snackPosition: SnackPosition.BOTTOM,
//       //   backgroundColor: Colors.green,
//       //   colorText: Colors.white,
//       // );
//     } catch (e) {
//       // ignore: avoid_print
//       print(e);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: isuploading == true
//           ? Center(
//               child: ValueListenableBuilder(
//                   valueListenable: downloadProgressNotifier,
//                   builder: (context, value, snapshot) {
//                     return Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               'Uploading.....',
//                               style: TextStyle(
//                                   fontSize: 18, fontWeight: FontWeight.w600),
//                             ),
//                           ],
//                         ),
//                         SizedBox(
//                           height: 20,
//                         ),
//                         LinearPercentIndicator(
//                           // animation: true,
//                           barRadius: const Radius.circular(10),
//                           // animationDuration: 400,
//                           lineHeight: 15.0,
//                           percent: downloadProgressNotifier.value / 100,
//                           backgroundColor: Colors.grey.shade300,
//                           progressColor: Colors.blue,
//                         ),
//                         const SizedBox(
//                           height: 15,
//                         ),
//                         Text("${downloadProgressNotifier.value}%",
//                           style: const TextStyle(
//                               fontSize: 20.0,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.black),
//                         ),
//                       ],
//                     );
//                   }),
//             )
//           : SingleChildScrollView(
//               child: Column(
//                 children: [
//                   GestureDetector(onTap: () {
//                       setState(() {
//          controller.value.isPlaying
//                 ? controller.pause()
//                 : controller.play();
//       });
//                   },
//                     child: Stack(children: [
//                      Container(
//                         width: MediaQuery.of(context).size.width,
//                         height: MediaQuery.of(context).size.height / 1.5,
//                         child: VideoPlayer(controller ),
//                       ),
//                     Positioned(bottom: MediaQuery.of(context).size.height / 3.5,
//                       child: Container(
//                         width: MediaQuery.of(context).size.width,
//                         // height: 30,
//                         // color: Colors.red,
//                         child: GestureDetector(onTap: () {
//                           setState(() {
//                              controller.value.isPlaying
//                                     ? controller.pause()
//                                     : controller.play();
//                           });
//                         },
//                           child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Container(width: 50,
//                               // color: Colors.amber,
//                               // child:Icon(
//                               //       controller.value.isPlaying
//                               //         //  controller.value.isPlaying ||
//                               //         //             controller.value.position >=
//                               //         //                 controller.value.duration
//                               //       ? Icons.pause
//                               //       : Icons. play_arrow,
//                               //       size: 50,color: Colors.white,
//                               //     ),

//       child:  controller.value.isPlaying
//       ?Container(height: 40,width: 40,decoration:
//       BoxDecoration(color: Colors.transparent),child: Icon(Icons.pause,
//       color: Colors.transparent,size: 25,),)
//       : Container(height: 40,width: 40,decoration:
//       BoxDecoration(color: Colors.white.withOpacity(0.7),borderRadius:
//       BorderRadius.circular(8)),
//       child:Icon(Icons.play_arrow,color: Colors.black,size: 25,),)

//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),

//                     ],

//                     ),
//                   ),
//                   const SizedBox(height: 20,),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                     width: MediaQuery.of(context).size.width,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         SizedBox(
//                           child: TextField(
//                             controller: comedianController,
//                             decoration: InputDecoration(
//                               filled: true,
//                               fillColor: Colors.white,
//                               labelText: "Comedian Name",
//                               labelStyle: mystyle(18),
//                               prefixIcon: const Icon(
//                                 CupertinoIcons.person_alt_circle,
//                               ),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(
//                           height: 15.0,
//                         ),
//                         SizedBox(
//                           child: TextField(
//                             controller: hashtagController,
//                             decoration: InputDecoration(
//                               filled: true,
//                               fillColor: Colors.white,
//                               labelText: "Hashtags",
//                               labelStyle: mystyle(18),
//                               prefixIcon: const Icon(CupertinoIcons.tag),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(
//                           height: 5.0,
//                         ),
//                         Text(
//                           " * Separate the hashtag with space",
//                           style: GoogleFonts.poppins(),
//                         ),
//                         const SizedBox(
//                           height: 15.0,
//                         ),
//                         SizedBox(
//                           child: TextField(
//                             controller: descriptionController,
//                             decoration: InputDecoration(
//                               filled: true,
//                               fillColor: Colors.white,
//                               labelText: "Description",
//                               labelStyle: mystyle(18),
//                               prefixIcon: const Icon(Icons.note_alt_outlined),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                             ),
//                             maxLines: 5,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   InkWell(
//                     onTap: () {
//                       uploadvideo();
//                       // _startUpload();
//                     },
//                     child: Container(
//                       height: 50.0,
//                       width: MediaQuery.of(context).size.width * 0.40,
//                       decoration: BoxDecoration(
//                           color: Colors.black,
//                           borderRadius: BorderRadius.circular(20.0)),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           const Icon(
//                             CupertinoIcons.cloud_upload,
//                             color: Colors.white,
//                           ),
//                           Text(
//                             "Upload Video",
//                             style: GoogleFonts.poppins(
//                               color: Colors.white,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 20.0,
//                   ),
//                 ],
//               ),
//             ),
//     );
//   }
// }

import 'dart:async';
import 'dart:convert';
import 'dart:io';

// ignore: library_prefixes
import 'package:dio/dio.dart' as Sdio;
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:random_string/random_string.dart';
import 'package:uuid/uuid.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_compress/video_compress.dart';
import 'package:video_player/video_player.dart';
import '../../variables.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:path/path.dart' as p;

// import 'package:video_thumbnail/video_thumbnail.dart';

class ConfirmPage extends StatefulWidget {
  final File videofile;
  final String videopath_astring;
  final ImageSource imageSource;

  const ConfirmPage(this.videofile, this.videopath_astring, this.imageSource);

  @override
  _ConfirmPageState createState() => _ConfirmPageState();
}

class _ConfirmPageState extends State<ConfirmPage> {
  late Subscription _subscription;
  late VideoPlayerController controller;
  bool isuploading = false;
  TextEditingController comedianController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController hashtagController = TextEditingController();
  double _percent = 0.0;
  double _uploadProgress = 0.0;
  bool _isUploading = true;
  Timer? _timer;
  bool isPlaying = false;
  @override
  void initState() {
    super.initState();
    _subscription = VideoCompress.compressProgress$.subscribe((progress) {
      debugPrint('progress: $progress');
    });
    setState(() {
      controller = VideoPlayerController.file(widget.videofile);
    });
    controller.initialize();
    controller.pause();
    // controller.setVolume(1);
    // controller.setLooping(true);
    //  _startTimer();
    //  controller = widget.controller;
    controller.addListener(() {
      if (controller.value.position >= controller.value.duration) {
        setState(() {
          isPlaying = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _subscription.unsubscribe();
    _timer?.cancel();
    controller.dispose();

    super.dispose();
  }

  //  void _startTimer() {
  //     _timer = Timer.periodic(Duration(milliseconds: 100), (Timer timer) {
  //       setState(() {
  //         if (_uploadProgress < 1.0) {
  //           _uploadProgress += 0.01;
  //           if (_uploadProgress < 0.9) {
  //             _percent = _uploadProgress;
  //           } else if (_uploadProgress >= 0.9 && _uploadProgress < 1.0) {
  //             _percent = 0.9;
  //           } else {
  //             _percent = 1.0;
  //           }
  //         } else {
  //           _uploadProgress = 1.0;
  //           _percent = 1.0;
  //           timer.cancel();
  //           _isUploading = false;
  //         }
  //       });
  //     });
  //   }
  Future<File> compressvideo() async {
    final filePath = widget.videofile.path ?? widget.videopath_astring;

    print('Original file size: ${File(filePath).lengthSync() / (1024 * 1024)} MB');
    final info = await VideoCompress.compressVideo(
      filePath,
      quality: VideoQuality.LowQuality, // Even smaller than MediumQuality
      deleteOrigin: false,
    );

    if (info == null || info.path == null) {
      throw Exception("Compression failed");
    }

    final compressedFile = File(info.path!);
    print('Compressed file size: ${compressedFile.lengthSync() / (1024 * 1024)} MB');

    return compressedFile;
  }

  // compressvideo() async {
  //   if (widget.imageSource == ImageSource.gallery) {
  //     return widget.videofile;
  //   } else {
  //     MediaInfo? mediaInfo = await VideoCompress.compressVideo(
  //       widget.videopath_astring,
  //       quality: VideoQuality.MediumQuality,
  //     );
  //     return File(mediaInfo!.path.toString());
  //     // return mediaInfo!.path.toString();
  //   }
  // }

  // Future<String?> _generateThumbnail(String file) async {
  //   final thumbnailAsUint8List = await VideoThumbnail.thumbnailFile(
  //     video: file,
  //      thumbnailPath: (await getTemporaryDirectory()).path,
  //     imageFormat: ImageFormat.JPEG,
  //     maxWidth:
  //         320, // specify the width of the thumbnail, let the height auto-scaled to keep the source aspect ratio
  //     quality: 50,
  //   );
  //   return thumbnailAsUint8List!;
  // }

  // getpreviewimage() async {
  //   print("${widget.videopath_astring}7777777777777777777777777777777");
  //   final thumbnailFile =
  //   //  _generateThumbnail(
  //   //     " https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4");
  //   await VideoCompress.getFileThumbnail(widget.videopath_astring);
  //   // print("${thumbnailFile}thumbnailFilethumbnailFilethumbnailFile");
  //   //  inspect(thumbnailFile);
  //   return thumbnailFile;
  // }
  Future<File> getpreviewimage() async {
    print("${widget.videopath_astring} - getting thumbnail...");

    // Step 1: Generate thumbnail at lower resolution
    final thumbnailFile = await VideoCompress.getFileThumbnail(
      widget.videopath_astring,
      quality: 50, // Lower quality for smaller size
      position: -1, // Use default frame
      // Optional: set maxHeight, maxWidth if needed
    );

    // Step 2: Compress the thumbnail further
    final compressedThumbnail = await FlutterImageCompress.compressAndGetFile(
      thumbnailFile.path,
      "${thumbnailFile.parent.path}/compressed_thumb.jpg",
      quality: 60, // Adjust for more compression
    );

    if (compressedThumbnail == null) {
      throw Exception("Thumbnail compression failed");
    }

    // print("Thumbnail size: ${compressedThumbnail.lengthSync() / 1024} KB");
    // Convert XFile to File
    final File compressedFile = File(compressedThumbnail.path);

    print("Thumbnail size: ${compressedFile.lengthSync() / 1024} KB");

    return compressedFile;
  }

  uploadVideotostorage(String id) async {
    UploadTask storageUploadTask = videosfolder.child(id).putFile(await compressvideo());
    TaskSnapshot storageTaskSnapshot = await storageUploadTask.whenComplete(() {});
    String downloadurl = await storageTaskSnapshot.ref.getDownloadURL();
    return downloadurl;
  }

  uploadVideoToStorageWithProgress1(String id) async {
    final file = await compressvideo();
    // final filePath = '$id.mp4';
    // final uploadTask =  videosfolder.child(filePath);
    final uploadTask = videosfolder.child(id).putFile(file);
    uploadTask.snapshotEvents.listen(
      (TaskSnapshot snapshot) {
        double progress = snapshot.bytesTransferred / snapshot.totalBytes;
        int percentage = (progress * 100).round();
        //double progress = count / total;
        setState(() {
          if (progress > 0.8) {
            print("ifffffffffffffff");
            // incrementProgress();
          } else {
            print("eelllssssseeeeeeeeeee");
            _uploadProgress = progress;
          }
        });
        print("Upload is $percentage% complete");
      },
      onError: (e) {
        setState(() {
          isuploading = false;
        });
        // Navigator.pop(context);
        Get.snackbar(
          "Fail!",
          "Upload failed:",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        print("Upload failed: $e");
      },
    );
    // Wait for the upload to complete
    final TaskSnapshot storageTaskSnapshot = await uploadTask;
    final String downloadUrl = await storageTaskSnapshot.ref.getDownloadURL();
    // print("Download URL: $downloadUrl");
    return downloadUrl;
  }
  // Future<String> uploadVideoToStorageWithProgress(
  //   String id, {
  //   bool addToVideosFolder = true,
  // }) async {
  //   final file = await compressvideo();
  //   // Conditionally set the path
  //   final path = 'video/$id.mp4';
  //   final uploadTask = videosfolder
  //       .child(path)
  //       .putFile(file); // FirebaseStorage.instance.ref().child(path).putFile(file);

  //   uploadTask.snapshotEvents.listen(
  //     (TaskSnapshot snapshot) {
  //       double progress = snapshot.bytesTransferred / snapshot.totalBytes;
  //       int percentage = (progress * 100).round();

  //       setState(() {
  //         if (progress > 0.8) {
  //           print("ifffffffffffffff");
  //           incrementProgress();
  //         } else {
  //           print("eelllssssseeeeeeeeeee");
  //           _uploadProgress = progress;
  //         }
  //       });
  //       setState(() {
  //         isuploading = false;
  //       });
  //       print("Upload is $percentage% complete");
  //     },
  //     onError: (e) {
  //       setState(() {
  //         isuploading = false;
  //       });
  //       Get.snackbar(
  //         "Fail!",
  //         "Upload failed",
  //         snackPosition: SnackPosition.BOTTOM,
  //         backgroundColor: Colors.red,
  //         colorText: Colors.white,
  //       );
  //       print("Upload failed: $e");
  //       if (e is FirebaseException) {
  //         print('Code: ${e.code}');
  //         print('Message: ${e.message}');
  //         print('Stack Trace: ${e.stackTrace}');
  //       }
  //     },
  //   );

  //   try {
  //     final TaskSnapshot storageTaskSnapshot = await uploadTask;
  //     final String downloadUrl = await storageTaskSnapshot.ref.getDownloadURL();
  //     return downloadUrl;
  //   } catch (e) {
  //     print("Final catch error: $e");
  //     rethrow;
  //   }
  // }
  Future<String> uploadVideoToStorageWithProgress(
    String id, {
    bool addToVideosFolder = true,
  }) async {
    final file = await compressvideo();
    final filePath = '$id.mp4';
    final Reference ref = videosfolder.child(filePath);

    UploadTask uploadTask;

    try {
      // Attempt normal putFile upload
      uploadTask = ref.putFile(file);
      uploadTask.snapshotEvents.listen(
        (TaskSnapshot snapshot) {
          double progress = snapshot.bytesTransferred / snapshot.totalBytes;
          int percentage = (progress * 100).round();

          setState(() {
            if (progress > 0.8) {
              incrementProgress();
            } else {
              _uploadProgress = progress;
            }
            isuploading = false;
          });

          print("Upload is $percentage% complete");
        },
        onError: (e) {
          setState(() {
            isuploading = false;
          });
          Get.snackbar(
            "Fail!",
            "Upload failed",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
          print("Upload failed: $e");
          if (e is FirebaseException) {
            print('Code: ${e.code}');
            print('Message: ${e.message}');
            print('Stack Trace: ${e.stackTrace}');
          }
        },
      );

      final TaskSnapshot snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print("putFile failed: $e");

      try {
        // Fallback to putData
        final data = await file.readAsBytes();
        final fallbackTask = ref.putData(data);
        final fallbackSnapshot = await fallbackTask;
        final fallbackDownloadUrl = await fallbackSnapshot.ref.getDownloadURL();
        return fallbackDownloadUrl;
      } catch (e) {
        print("putData failed: $e");
        Get.snackbar(
          "Fail!",
          "Fallback upload failed",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        rethrow;
      }
    }
  }

  sendFile(String url, File file) async {
    Sdio.Dio dio = Sdio.Dio();
    print("${dio}diodiodiodiodiodiodiodio");
    var formdata = Sdio.FormData();
    print("${formdata}formdataformdataformdataformdataformdataformdata");
    // inspect(formdata);
    formdata.files.add(
      MapEntry(
        "file",
        await Sdio.MultipartFile.fromFile(
          file.path,
          filename: p.basename(widget.videopath_astring),
        ),
      ),
    );
    formdata.fields.add(const MapEntry("visibility", "public"));
    var response = await dio.post(
      url,
      data: formdata,
      options: Sdio.Options(
        headers: {
          "accept": "*/*",
          "Content-Type": "multipart/form-data",
          "key": "TrGVpHLiKHI7WDwmdU9SdVWZ664ed6e7",
          // "key": "qf18Xrgg6SRv5b0YdSFfyIWX65f3cee1"
        },
      ),
      onSendProgress: (count, total) {
        double progress = count / total;
        setState(() {
          if (progress > 0.8) {
            print("ifffffffffffffff");
            incrementProgress();
          } else {
            print("eelllssssseeeeeeeeeee");

            _uploadProgress = progress;
          }
        });
        print("Upload progress: $progress");
        // debugPrint(
        //     'count------->>> ${count}-------->>> total-------->>>> ${total}');
      },
    );
    // incrementProgress(_uploadProgress, 0.9, Duration(seconds: 1));
    print("${response}responseresponseresponseresponseresponseresponseresponseresponse");
    var json = jsonDecode(response.toString());
    print("${json}jsonjsonjsonjsonjsonjsonjsonjson");
    var videourl = json['url'];
    print("${videourl}videourlvideourlvideourlvideourlvideourlvideourl");
    return videourl;
  }

  getVideo() async {
    var video = widget.videofile;
    print("${video}videovideovideovideo");
    //upload video
    //scenario  one - upload image as poart of formdata
    String res2 = await sendFile("https://muse.ai/api/files/upload", video);
    print("${res2}res2res2res2res2res2res2res2");
    print(res2.toString());
    return res2;
  }

  Future<String> uploadImagetostorage(String id) async {
    try {
      final File file = await getpreviewimage();

      if (!file.existsSync()) {
        throw Exception("File does not exist: ${file.path}");
      }

      print("Uploading image: ${file.path}, size: ${file.lengthSync() / 1024} KB");

      final UploadTask uploadTask = imagesfolder.child(id).putFile(file);

      uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
        double progress = snapshot.bytesTransferred / snapshot.totalBytes;
        print("Upload progress: ${(progress * 100).toStringAsFixed(2)}%");
      });

      final TaskSnapshot snapshot = await uploadTask;

      final String downloadUrl = await snapshot.ref.getDownloadURL();
      print("Download URL: $downloadUrl");

      return downloadUrl;
    } catch (e) {
      print("Image upload failed: $e");

      Get.snackbar(
        "Upload Failed",
        "Could not upload image",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      rethrow;
    }
  }

  // uploadImagetostorage(String id) async {
  //   print("${id}idididididididii");
  //   UploadTask storageUploadTask = imagesfolder.child(id).putFile(await getpreviewimage());
  //   print("${storageUploadTask}storageUploadTaskstorageUploadTaskstorageUploadTask");
  //   TaskSnapshot storageTaskSnapshot = await storageUploadTask.whenComplete(() {});
  //   String downloadurl = await storageTaskSnapshot.ref.getDownloadURL();
  //   // print("${downloadurl}downloadurldownloadurldownloadurldownloadurldownloadurldownloadurl");
  //   return downloadurl;
  // }

  void incrementProgress() {
    _timer?.cancel();

    // debugPrint('_uploadProgress------------->>> ${_uploadProgress}');
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      setState(() {
        if (_uploadProgress < 0.99) {
          _uploadProgress += 0.01;
          // debugPrint('_uploadProgress---22222---------->>> ${_uploadProgress}');

          if (_uploadProgress >= 0.99) {
            _uploadProgress = 0.99;
            setState(() {
              isuploading = false;
            });
            Navigator.pop(context);
            Get.snackbar(
              "Success!",
              "Video uploaded successfully",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.green,
              colorText: Colors.white,
            );
          }
        } else {
          timer.cancel();
        }
      });
    });
  }

  // Upload Video
  uploadvideo() async {
    setState(() {
      isuploading = true;
    });
    try {
      var firebaseuseruid = FirebaseAuth.instance.currentUser!.uid;
      print("${firebaseuseruid}000000000000000");
      DocumentSnapshot userdoc = await usercollection.doc(firebaseuseruid).get();
      print("${userdoc}11111111111111111111111");
      String video = await uploadVideoToStorageWithProgress1(
        firebaseuseruid,
        // addToVideosFolder: true,
      );

      /// await getVideo();
      print("${video}");
      String videoid = const Uuid().v1();
      print("${videoid}3333333333333333333333333333333333");
      String previewimage = await uploadImagetostorage(videoid);
      final rawData = userdoc.data();
      String? userName = "";
      String? profilePic = "";
      if (rawData != null) {
        final data = rawData as Map<String, dynamic>;
        userName = data['userName'] as String?;
        profilePic = data['profilePic'] as String?; // or handle gracefully
      }

      print("${previewimage}44444444444444444444");
      videoscollection.doc(videoid).set({
        'username': userName,
        'uid': firebaseuseruid,
        'profilepic': profilePic,
        'id': videoid,
        'likes': [],
        'commentcount': 0,
        'sharecount': 0,
        'comedianname': comedianController.text,
        'description': descriptionController.text,
        'hashtags': (hashtagController.text).split(" "),
        'videourl': "${video.split('data')[0]}videos.mp4",
        'previewimage': previewimage,
        'isFlagged': false,
      });
      print("555555555555555555555555555");
      final hashtags = (hashtagController.text).split(" ");
      for (var i = 0; i < hashtags.length; i++) {
        var hashData = await hashtagcollection.where("hashtag", isEqualTo: hashtags[i]).get();
        if (hashData.docs.isEmpty) {
          var id = randomString(10);
          hashtagcollection.doc(id).set({
            "hashtag": hashtags[i],
            "count": 1,
            "id": id,
            "description": "",
          });
          hashtagcollection.doc(id).collection("videoThumbnail").add({
            "thumbnailImage": previewimage,
            "videoId": videoid,
          });
        } else {
          final docId = (hashData.docs[0].data() as dynamic)["id"];
          final count = (hashData.docs[0].data() as dynamic)["count"];
          hashtagcollection.doc(docId).update({"count": count + 1});
          hashtagcollection.doc(docId).collection("videoThumbnail").add({
            "thumbnailImage": previewimage,
            "videoId": videoid,
          });
        }
      }
      print("66666666666666666");
      setState(() {
        isuploading = false;
      });
      Navigator.pop(context);
      Get.snackbar(
        "Success!",
        "Video uploaded successfully",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      // ignore: avoid_print
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          isuploading == true
              ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Uploading......", style: mystyle(25), selectionColor: Colors.white),
                    SizedBox(height: 20),

                    // const CircularProgressIndicator(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        LinearPercentIndicator(
                          // animateFromLastPercent: _isUploading,
                          addAutomaticKeepAlive: true,
                          animationDuration: 5000,
                          width: MediaQuery.of(context).size.width * 0.7,
                          lineHeight: 30.0,
                          percent: _isUploading ? _uploadProgress : 1.0,
                          // backgroundColor: Colors.blue,
                          progressColor: Colors.green,
                          center: Text(
                            '${(_uploadProgress * 100).toInt()}%',
                            style: TextStyle(fontSize: 20.0),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ],
                ),
              )
              : SingleChildScrollView(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          controller.value.isPlaying ? controller.pause() : controller.play();
                        });
                      },
                      child: Stack(
                        children: [
                          Container(
                            width: MediaQuery.of(context).size.width,
                            height: MediaQuery.of(context).size.height / 1.5,
                            child: VideoPlayer(controller),
                          ),
                          Positioned(
                            bottom: MediaQuery.of(context).size.height / 3.5,
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              // height: 30,
                              // color: Colors.red,
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    controller.value.isPlaying
                                        ? controller.pause()
                                        : controller.play();
                                  });
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 50,

                                      // color: Colors.amber,
                                      // child:Icon(
                                      //       controller.value.isPlaying
                                      //         //  controller.value.isPlaying ||
                                      //         //             controller.value.position >=
                                      //         //                 controller.value.duration
                                      //       ? Icons.pause
                                      //       : Icons. play_arrow,
                                      //       size: 50,color: Colors.white,
                                      //     ),
                                      child:
                                          controller.value.isPlaying
                                              ? Container(
                                                height: 40,
                                                width: 40,
                                                decoration: BoxDecoration(
                                                  color: Colors.transparent,
                                                ),
                                                child: Icon(
                                                  Icons.pause,
                                                  color: Colors.transparent,
                                                  size: 25,
                                                ),
                                              )
                                              : Container(
                                                height: 40,
                                                width: 40,
                                                decoration: BoxDecoration(
                                                  color: Colors.white.withOpacity(0.7),
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: Icon(
                                                  Icons.play_arrow,
                                                  color: Colors.black,
                                                  size: 25,
                                                ),
                                              ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // SizedBox(
                    //   width: MediaQuery.of(context).size.width,
                    //   height: MediaQuery.of(context).size.height / 1.5,
                    //   child: VideoPlayer(controller),
                    // ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      width: MediaQuery.of(context).size.width,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            child: TextField(
                              controller: comedianController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                labelText: "Comedian Name",
                                labelStyle: mystyle(18),
                                prefixIcon: const Icon(CupertinoIcons.person_alt_circle),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                              ),
                            ),
                          ),
                          const SizedBox(height: 15.0),
                          SizedBox(
                            child: TextField(
                              controller: hashtagController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                labelText: "Hashtags",
                                labelStyle: mystyle(18),
                                prefixIcon: const Icon(CupertinoIcons.tag),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                              ),
                            ),
                          ),
                          const SizedBox(height: 5.0),
                          Text(" * Separate the hashtag with space", style: GoogleFonts.poppins()),
                          const SizedBox(height: 15.0),
                          SizedBox(
                            child: TextField(
                              controller: descriptionController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                labelText: "Description",
                                labelStyle: mystyle(18),
                                prefixIcon: const Icon(Icons.note_alt_outlined),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                              ),
                              maxLines: 5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    InkWell(
                      onTap: () {
                        uploadvideo();
                        // _startUpload();
                      },
                      child: Container(
                        height: 50.0,
                        width: MediaQuery.of(context).size.width * 0.40,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            const Icon(CupertinoIcons.cloud_upload, color: Colors.white),
                            Text(
                              "Upload Video",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20.0),
                  ],
                ),
              ),
    );
  }
}
