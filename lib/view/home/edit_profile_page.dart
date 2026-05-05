import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import 'package:video_compress/video_compress.dart';
import '../../common_functions/common_imports.dart';

// ignore: must_be_immutable
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({Key? key}) : super(key: key);

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

enum AppState {
  free,
  picked,
  cropped,
}

class _EditProfilePageState extends State<EditProfilePage> {
  late bool isuploading;
  late AppState state;
  late File _image;
  late String _videoString;
  bool imageSelected = false;
  bool isLoading = false;
  final picker = ImagePicker();
  // UserModel user;
  var name = "";
  var userName = "";
  var description = "";
  var profilePicUrl = "";
  var profileVideoUrl = "";
  var profileVideoThumbnail = "";

  TextEditingController nameController =
      TextEditingController(text: Get.parameters[NMParameters.name]);
  TextEditingController userNameController =
      TextEditingController(text: Get.parameters[NMParameters.userName]);
  TextEditingController descriptionController =
      TextEditingController(text: Get.parameters[NMParameters.description]);

  void saveuserdetails() {}
  @override
  void initState() {
    name = Get.parameters[NMParameters.name] ?? "";
    userName = Get.parameters[NMParameters.userName] ?? "";
    description = Get.parameters[NMParameters.description] ?? "";
    profilePicUrl = Get.parameters[NMParameters.profilePic] ?? NMParameters.defalutUserProfilePic;
    profileVideoUrl = Get.parameters[NMParameters.profileVideoUrl] ?? "";
    profileVideoThumbnail = Get.parameters[NMParameters.profileVideoThumbnail] ?? "";
    super.initState();
  }

//Image Upload Sheet
  showUploadImageActionSheet() {
    return showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        actions: [
          CupertinoActionSheetAction(
            child: const Text(NPlaceholderStrings.camera),
            onPressed: () {
              getImage(ImageSource.camera);
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Choose form Gallery'),
            onPressed: () {
              getImage(ImageSource.gallery);
            },
          )
        ],
        cancelButton: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: () {
            Navigator.pop(context, 'Cancel');
          },
          child: const Text('Cancel'),
        ),
      ),
    );
  }

  //get Image
  Future getImage(ImageSource source) async {
    final image = await picker.pickImage(source: source);
    if (image == null) return;
    setState(() {
      _image = File(image.path);
      imageSelected = true;
      state = AppState.cropped;
      Navigator.pop(context);
    });
  }

  //Video
  // showoptionsdialog() {
  //   return showDialog(
  //       context: context,
  //       builder: (context) {
  //         return SimpleDialog(
  //           children: [
  //             SimpleDialogOption(
  //               onPressed: () => pickvideo(ImageSource.gallery),
  //               child: Text(
  //                 "Gallery",
  //                 style: mystyle(20),
  //               ),
  //             ),
  //             SimpleDialogOption(
  //               onPressed: () => pickvideo(ImageSource.camera),
  //               child: Text(
  //                 "Camera",
  //                 style: mystyle(20),
  //               ),
  //             ),
  //             SimpleDialogOption(
  //               onPressed: () => Navigator.pop(context),
  //               child: Text(
  //                 "Cancel",
  //                 style: mystyle(20),
  //               ),
  //             ),
  //           ],
  //         );
  //       });
  // }

  // pickvideo(ImageSource src) async {
  //   Navigator.pop(context);
  //   final video = await ImagePicker().pickVideo(source: src);
  //   if (video != null) {
  //     setState(() {
  //       _videoFile = File(video.path);
  //       _videoString = video.path;
  //     });
  //     final File thumbnail = await getpreviewimage();
  //     setState(() {
  //       _videoThumbnail = thumbnail.toString();
  //       _videoThumbnailFile = thumbnail;
  //     });
  //   }
  // }

  getpreviewimage() async {
    final thumbnailFile = await VideoCompress.getFileThumbnail(
      _videoString,
    );
    return thumbnailFile;
  }

  //Upload Image
  Future uploadImage(String id) async {
    UploadTask storageUploadTask = imagesfolder.child(id).putFile(await getpreviewimage());
    TaskSnapshot storageTaskSnapshot = await storageUploadTask.whenComplete(() {});
    String downloadurl = await storageTaskSnapshot.ref.getDownloadURL();
    return downloadurl;
  }

  //Upload Image
  Future uploadProfileImage(String id) async {
    UploadTask storageUploadTask = profileImagesfolder.child(id).putFile(_image);
    TaskSnapshot storageTaskSnapshot = await storageUploadTask.whenComplete(() {});
    String downloadurl = await storageTaskSnapshot.ref.getDownloadURL();
    return downloadurl;
  }

  // uploadvideotostorage(String id) async {
  //   UploadTask storageUploadTask =
  //       profileVideosfolder.child(id).putFile(_videoFile);
  //   TaskSnapshot storageTaskSnapshot =
  //       await storageUploadTask.whenComplete(() {});
  //   String downloadurl = await storageTaskSnapshot.ref.getDownloadURL();
  //   return downloadurl;
  // }

  updateData() async {
    setState(() {
      isLoading = true;
      isuploading = true;
    });
    try {
      var firebaseuseruid = FirebaseAuth.instance.currentUser!.uid;
      var collection = FirebaseFirestore.instance.collection(NMParameters.users);
      if (imageSelected) {
        final updatedProfilePicUrl = await uploadProfileImage(const Uuid().v1());
        await collection
            .doc(firebaseuseruid)
            .update({NMParameters.profilePic: updatedProfilePicUrl});
      }

      if (name != nameController.text) {
        await collection.doc(firebaseuseruid).update({NMParameters.name: nameController.text});
      }
      if (userName != userNameController.text) {
        await collection
            .doc(firebaseuseruid)
            .update({NMParameters.userName: userNameController.text});
      }
      if (description != descriptionController.text) {
        await collection
            .doc(firebaseuseruid)
            .update({NMParameters.description: descriptionController.text});
      }
      NMALertMessaging.showSnackBarSuceesMessage(context, "Profile Updated", 5);
      // Get.snackbar(
      //   "Success",
      //   "Profile Updated",
      //   snackPosition: SnackPosition.BOTTOM,
      //   backgroundColor: Colors.green,
      //   colorText: Colors.white,
      // );

      Navigator.of(context).pushReplacement(MaterialPageRoute(
          builder: (context) => ProfilePage(FirebaseAuth.instance.currentUser!.uid)));

      setState(() {
        isLoading = false;
        isuploading = false;
      });
    } catch (e) {
      Get.snackbar(
        "Oops",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      setState(() {
        isLoading = false;
        isuploading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          NNavigationTitleStrings.editProfile,
          style: GoogleFonts.poppins(
              color: Colors.black, fontSize: MyFonts.size20, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 130,
                          width: 130,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              130.0,
                            ),
                            image: (imageSelected)
                                ? DecorationImage(
                                    image: FileImage(_image),
                                    fit: BoxFit.fill,
                                  )
                                : (profilePicUrl != "")
                                    ? DecorationImage(
                                        image: NetworkImage(profilePicUrl!),
                                        fit: BoxFit.fill,
                                      )
                                    : null,
                            border: Border.all(color: Colors.purple),
                            color: Colors.grey,
                          ),
                        ),
                        Positioned(
                          bottom: 10.0,
                          right: 0.0,
                          child: InkWell(
                            onTap: () {
                              showUploadImageActionSheet();
                            },
                            child: Container(
                              height: 35.0,
                              width: 35.0,
                              decoration: BoxDecoration(
                                color: Colors.purple,
                                borderRadius: BorderRadius.circular(35.0),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.edit_outlined,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(
                  height: 50.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const Icon(
                      CupertinoIcons.person_crop_circle,
                      size: 30.0,
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.80,
                      child: TextField(
                        controller: nameController,
                        decoration: InputDecoration(
                          labelText: "Name",
                          labelStyle: GoogleFonts.poppins(),
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(10.0),
                            ),
                          ),
                          focusColor: Colors.purpleAccent,
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 20.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const Icon(
                      CupertinoIcons.person,
                      size: 30.0,
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.80,
                      child: TextField(
                        controller: userNameController,
                        decoration: InputDecoration(
                          labelText: "UserName",
                          labelStyle: GoogleFonts.poppins(),
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(10.0),
                            ),
                          ),
                          focusColor: Colors.purpleAccent,
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 20.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const Icon(
                      Icons.note_alt_outlined,
                      size: 30.0,
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.80,
                      child: TextField(
                        controller: descriptionController,
                        maxLines: 5,
                        decoration: InputDecoration(
                          labelText: "Description",
                          labelStyle: GoogleFonts.poppins(),
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(10.0),
                            ),
                          ),
                          focusColor: Colors.purpleAccent,
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 60.0,
                ),
                InkWell(
                  onTap: () {
                    if (!isLoading) {
                      updateData();
                    }
                  },
                  child: Container(
                    height: 50,
                    width: 150,
                    decoration: BoxDecoration(
                      color: Colors.purple,
                      borderRadius: BorderRadius.circular(50.0),
                    ),
                    child: Center(
                      child: (isLoading)
                          ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  CupertinoIcons.floppy_disk,
                                  size: 30,
                                  color: Colors.white,
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  NButtonLabelStrings.saveProfile,
                                  style: GoogleFonts.poppins(
                                      color: Colors.white, fontSize: MyFonts.size18),
                                ),
                              ],
                            ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
