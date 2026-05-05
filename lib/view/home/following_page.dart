import '../../common_functions/common_imports.dart';

class FollowingPage extends StatefulWidget {
  const FollowingPage({Key? key}) : super(key: key);

  @override
  _FollowingPageState createState() => _FollowingPageState();
}

class _FollowingPageState extends State<FollowingPage> {
  followuser(String targetUserId) async {
    var onlineuser = FirebaseAuth.instance.currentUser!.uid;

    usercollection.doc(targetUserId).collection('followers').doc(onlineuser).delete();
    usercollection.doc(onlineuser).collection('following').doc(targetUserId).delete();

    setState(() {});
  }

  getFollowingStatus(String id) async {
    DocumentSnapshot data = await usercollection
        .doc(id)
        .collection('followers')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .get();
    if (data.exists) {
      return true;
    } else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          NNavigationTitleStrings.following,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: MyFonts.size20,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
        elevation: 0.0,
      ),
      body: StreamBuilder(
        stream: usercollection
            .doc(FirebaseAuth.instance.currentUser!.uid)
            .collection(NMParameters.following)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          return ListView.builder(
            itemCount: (snapshot.data as dynamic).docs.length,
            itemBuilder: (context, index) {
              DocumentSnapshot uds = (snapshot.data as dynamic).docs[index];
              return Container(
                padding: const EdgeInsets.all(5.0),
                margin: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                      backgroundImage: NetworkImage(uds[NMParameters.profilePic]),
                      radius: 20,
                    ),
                    Column(
                      children: [
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          uds[NMParameters.userName],
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          uds[NMParameters.name],
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    FutureBuilder(
                      future: getFollowingStatus(uds.id),
                      builder: (context, snapshot) {
                        return InkWell(
                          onTap: () {
                            followuser(
                              uds.id,
                            );
                          },
                          borderRadius: BorderRadius.circular(5.0),
                          child: Container(
                            height: 30,
                            width: 80,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.purple),
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                            child: Center(
                              child: Text(
                                NLabelStrings.unfollow,
                                style: GoogleFonts.poppins(
                                  color: Colors.purple,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
