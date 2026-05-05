import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:naturalbornfoolmobile/common_functions/common_imports.dart';
import 'package:naturalbornfoolmobile/widget/home/confirm_widget.dart';
import '../../widget/search/search_bar.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({Key? key}) : super(key: key);

  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late Stream hashtagSnap;
  late Stream hashtagVidSnap;
  @override
  void initState() {
    super.initState();
    hashtagSnap = hashtagcollection.orderBy("count", descending: true).limit(3).snapshots();
  }

  //Video Upload
  pickvideo(ImageSource src) async {
    Navigator.pop(context);
    final video = await ImagePicker().pickVideo(source: src);
    if (video != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ConfirmPage(File(video.path), video.path, src),
        ),
      );
    }
  }

//Video upload dialog
  showoptionsdialog() {
    return showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          children: [
            SimpleDialogOption(
              onPressed: () => pickvideo(ImageSource.gallery),
              child: Text(
                NPlaceholderStrings.gallery,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SimpleDialogOption(
              onPressed: () => pickvideo(ImageSource.camera),
              child: Text(
                NPlaceholderStrings.camera,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context),
              child: Text(
                NPlaceholderStrings.cancel,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget profilePick(BuildContext context) {
    return Positioned(
      bottom: 10.0,
      left: 10.0,
      right: 10.0,
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.95,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                showoptionsdialog();
              },
              borderRadius: BorderRadius.circular(50.0),
              child: Container(
                height: 50,
                width: MediaQuery.of(context).size.width * 0.35,
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(50.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const Icon(
                      Icons.video_collection_outlined,
                      color: Colors.white,
                    ),
                    Text(
                      "Add Video",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ],
                ),
              ),
            ),
            InkWell(
              onTap: () {
                Get.to(
                  ProfilePage(FirebaseAuth.instance.currentUser!.uid),
                );
              },
              borderRadius: BorderRadius.circular(50.0),
              child: Container(
                height: 50,
                width: MediaQuery.of(context).size.width * 0.35,
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F2F2),
                  borderRadius: BorderRadius.circular(50.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      "Account",
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Icon(
                      CupertinoIcons.person_crop_circle,
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: MediaQuery.of(context).size.height,
        padding: const EdgeInsets.all(8.0),
        child: Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    showSearch(context: context, delegate: SearchBarCustom());
                  },
                  borderRadius: BorderRadius.circular(5.0),
                  child: Container(
                    height: 40,
                    width: MediaQuery.of(context).size.width * 0.9,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    child: Center(
                      child: Text(
                        "Search",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 20.0,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 80.0),
              child: StreamBuilder(
                stream: hashtagSnap,
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return ListView.builder(
                    itemCount: (snapshot.data as dynamic).docs.length,
                    itemBuilder: (context, index) {
                      DocumentSnapshot ds = (snapshot.data as dynamic).docs[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10.0),
                        // height: 500,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black12),
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        height: 40,
                                        width: 40,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(50.0),
                                          color: const Color(0xFFF2F2F2),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "#",
                                            style: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w500,
                                              fontSize: MyFonts.size18,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 10.0,
                                      ),
                                      Text(
                                        ds[NMParameters.hashtag].toString().replaceAll("#", ""),
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Get.toNamed(
                                        Routes.hashtag,
                                        parameters: {
                                          NMParameters.hashtag: ds[NMParameters.hashtag],
                                          NMParameters.description: ds[NMParameters.description],
                                          NMParameters.vid: ds[NMParameters.id],
                                        },
                                      );
                                    },
                                    child: Container(
                                      height: 40,
                                      width: 70,
                                      decoration: BoxDecoration(
                                        color: Colors.purple.shade50,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Center(
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              ds["count"].toString(),
                                              style: GoogleFonts.poppins(
                                                fontWeight: FontWeight.w500,
                                                color: Colors.purple,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 2.0,
                                            ),
                                            const Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              size: 16,
                                              color: Colors.purple,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              Container(
                                height: 200,
                                padding: const EdgeInsets.all(10.0),
                                child: StreamBuilder(
                                  stream: hashtagcollection
                                      .doc(ds["id"])
                                      .collection("videoThumbnail")
                                      .snapshots(),
                                  builder: (context, snapshot) {
                                    if (!snapshot.hasData) {
                                      return const Center(
                                        child: CircularProgressIndicator(),
                                      );
                                    }
                                    return ListView.builder(
                                      itemCount: (snapshot.data as dynamic).docs.length,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, vidindex) {
                                        DocumentSnapshot vds =
                                            (snapshot.data as dynamic).docs[vidindex];
                                        return InkWell(
                                          onTap: () {
                                            Get.toNamed(Routes.singlevideo,
                                                parameters: {"vid": vds["videoId"]});
                                          },
                                          child: Container(
                                            height: 150,
                                            width: 120,
                                            margin: const EdgeInsets.only(right: 5.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(10.0),
                                              image: DecorationImage(
                                                image: NetworkImage(
                                                  vds["thumbnailImage"],
                                                ),
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            // --
            profilePick(context),
          ],
        ),
      ),
    );
  }
}
