import 'package:timeago/timeago.dart' as _tago;
import '../../common_functions/common_imports.dart';

class CommentsPage extends StatefulWidget {
  final String id, userid;
  // ignore: use_key_in_widget_constructors
  const CommentsPage(this.id, this.userid);
  @override
  _CommentsPageState createState() => _CommentsPageState();
}

class _CommentsPageState extends State<CommentsPage> {
  late String uid;
  TextEditingController commentcontroller = TextEditingController();

  @override
  void initState() {
    super.initState();
    uid = FirebaseAuth.instance.currentUser!.uid;
  }

  getProfilePic(String id) async {
    DocumentSnapshot data = await usercollection.doc(id).get();
    return (data.data() as dynamic)[NMParameters.profilePic];
  }

  publishcomment() async {
    if (commentcontroller.text.isNotEmpty) {
      DocumentSnapshot userdoc = await usercollection.doc(uid).get();
      var alldocs = await videoscollection.doc(widget.id).collection(NMParameters.comments).get();
      int length = alldocs.docs.length;
      videoscollection.doc(widget.id).collection(NMParameters.comments).doc('Comment $length').set({
        NMParameters.username: (userdoc.data() as dynamic)[NMParameters.userName],
        NMParameters.uid: uid,
        NMParameters.profilepic: (userdoc.data() as dynamic)[NMParameters.profilePic],
        NMParameters.comment: commentcontroller.text,
        NMParameters.likes: [],
        NMParameters.time: DateTime.now(),
        NMParameters.id: 'Comment $length',
      });
      commentcontroller.clear();
      DocumentSnapshot doc = await videoscollection.doc(widget.id).get();
      videoscollection.doc(widget.id).update({
        NMParameters.commentcount: (doc.data() as dynamic)[NMParameters.commentcount] + 1,
      });

      notificationCollection.doc().set({
        NMParameters.fromId: uid,
        NMParameters.name: (userdoc.data() as dynamic)[NMParameters.userName],
        NMParameters.profilePic: (userdoc.data() as dynamic)[NMParameters.profilePic],
        NMParameters.message: "commented on your post",
        NMParameters.toId: widget.userid,
      });
    }
  }

  likecomment(String id) async {
    DocumentSnapshot doc =
        await videoscollection.doc(widget.id).collection(NMParameters.comments).doc(id).get();
    if ((doc.data() as dynamic)[NMParameters.likes].contains(uid)) {
      videoscollection.doc(widget.id).collection(NMParameters.comments).doc(id).update({
        NMParameters.likes: FieldValue.arrayRemove([uid]),
      });
    } else {
      videoscollection.doc(widget.id).collection(NMParameters.comments).doc(id).update({
        NMParameters.likes: FieldValue.arrayUnion([uid]),
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          NNavigationTitleStrings.comments,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: MyFonts.size20,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(8.0),
          // height: MediaQuery.of(context).size.height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: StreamBuilder(
                  stream:
                      videoscollection
                          .doc(widget.id)
                          .collection(NMParameters.comments)
                          .orderBy(NMParameters.time, descending: true)
                          .snapshots(),
                  builder: (BuildContext context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return ListView.builder(
                      itemCount: (snapshot.data as dynamic).docs.length,
                      itemBuilder: (BuildContext context, int index) {
                        DocumentSnapshot comment = (snapshot.data as dynamic).docs[index];
                        return ListTile(
                          leading: FutureBuilder(
                            future: getProfilePic((comment.data() as dynamic)[NMParameters.uid]),
                            builder: (context, snapshot) {
                              return CircleAvatar(
                                backgroundColor: Colors.white,
                                backgroundImage: NetworkImage(
                                  (snapshot.data != null)
                                      ? snapshot.data.toString()
                                      : NMParameters.defalutUserProfilePic,
                                ),
                              );
                            },
                          ),
                          title: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                (comment.data() as dynamic)[NMParameters.username] ?? "No Name",
                                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(width: 5.0),
                              Flexible(
                                child: Text(
                                  (comment.data() as dynamic)[NMParameters.comment] ?? "",
                                  softWrap: true,
                                  overflow: TextOverflow.visible,
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey.shade600,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          subtitle: Row(
                            children: [
                              Text(
                                _tago.format(
                                  (comment.data() as dynamic)[NMParameters.time].toDate(),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                '${(comment.data() as dynamic)[NMParameters.likes].length} likes',
                              ),
                            ],
                          ),
                          trailing: InkWell(
                            onTap: () => likecomment((comment.data() as dynamic)[NMParameters.id]),
                            child:
                                (comment.data() as dynamic)[NMParameters.likes].contains(uid)
                                    ? const Icon(Icons.favorite, size: 25, color: Colors.red)
                                    : const Icon(Icons.favorite_border, size: 25),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              ListTile(
                title: TextFormField(
                  controller: commentcontroller,
                  decoration: InputDecoration(
                    labelText: NPlaceholderStrings.commentPlace,
                    labelStyle: GoogleFonts.poppins(),
                    enabledBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                // ignore: deprecated_member_use
                trailing: IconButton(
                  onPressed: () => publishcomment(),
                  icon: const Icon(Icons.send),
                  color: Colors.purple,
                  iconSize: 30,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
