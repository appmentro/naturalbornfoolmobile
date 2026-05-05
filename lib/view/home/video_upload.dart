import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:naturalbornfoolmobile/widget/home/confirm_widget.dart';
import '../../common_functions/common_imports.dart';
import 'package:flutter/cupertino.dart';

class AddVideoPage extends StatefulWidget {
  const AddVideoPage({Key? key}) : super(key: key);

  @override
  _AddVideoPageState createState() => _AddVideoPageState();
}

class _AddVideoPageState extends State<AddVideoPage> {
  late File videofile;
  pickvideo(ImageSource src) async {
    Navigator.pop(context);
    final video = await ImagePicker().pickVideo(source: src);
    // inspect(video);
    if (video != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ConfirmPage(File(video.path), video.path, src),
        ),
      );
    }
  }

  showUploadImageActionSheet() {
    return showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        actions: [
          CupertinoActionSheetAction(
            child: const Text(NPlaceholderStrings.camera),
            onPressed: () {
              pickvideo(ImageSource.camera);
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Choose form Gallery'),
            onPressed: () {
              pickvideo(ImageSource.gallery);
            },
          )
        ],
        cancelButton: CupertinoActionSheetAction(
          isDefaultAction: true,
          child: const Text('Cancel'),
          onPressed: () {
            Navigator.pop(context, 'Cancel');
          },
        ),
      ),
    );
  }
  // showoptionsdialog() {
  //   return showDialog(
  //       context: context,
  //       builder: (context) {
  //         return SimpleDialog(
  //           children: [
  //             SimpleDialogOption(
  //               onPressed: () {
  //                 pickvideo(ImageSource.gallery);
  //                 Navigator.pop(context);
  //               },
  //               child: Text(
  //                 NPlaceholderStrings.gallery, //
  //                 style: mystyle(20),
  //               ),
  //             ),
  //             SimpleDialogOption(
  //               onPressed: () {
  //                 pickvideo(ImageSource.camera);
  //                 Navigator.pop(context);
  //               },
  //               child: Text(
  //                 NPlaceholderStrings.camera,
  //                 style: mystyle(20),
  //               ),
  //             ),
  //             SimpleDialogOption(
  //               onPressed: () => Navigator.pop(context),
  //               child: Text(
  //                 NPlaceholderStrings.cancel,
  //                 style: mystyle(20),
  //               ),
  //             ),
  //           ],
  //         );
  //       });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: InkWell(
        onTap: () => {
          showDialog(
              context: context,
              builder: (context) {
                return Center(
                  child: AlertDialog(
                    actions: [
                      TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            showUploadImageActionSheet();
                          },
                          child: Text(
                            NPlaceholderStrings.yesB,
                            style: GoogleFonts.poppins(),
                          )),
                      TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            NPlaceholderStrings.noB,
                            style: GoogleFonts.poppins(),
                          )),
                    ],
                    title: Text(
                      NPlaceholderStrings.comedian,
                      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                );
              })
          //
        },
        child: Center(
          child: Container(
            width: 190,
            height: 50,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.bottomRight,
                stops: const [0.1, 0.5, 0.9],
                colors: [
                  Colors.grey[700]!.withOpacity(0.8),
                  Colors.grey[800]!.withOpacity(0.8),
                  Colors.grey[900]!.withOpacity(0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.upload_file,
                    color: Colors.white,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    "Add Video",
                    style: mystyle(20, Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
