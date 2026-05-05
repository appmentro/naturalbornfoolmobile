import 'package:naturalbornfoolmobile/view/home/chat_page.dart';
import 'package:naturalbornfoolmobile/widget/search/chat_search.dart';
import '../../common_functions/common_imports.dart';

class MessagePage extends StatefulWidget {
  const MessagePage({Key? key}) : super(key: key);

  @override
  _MessagePageState createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  bool isSearching = false;
  String myName = "",
      myProfilePic = NMParameters.defalutUserProfilePic,
      myUserName = "",
      myEmail = "";
  late String onlineUser;
  // late Stream usersStream, chatRoomsStream;
  TextEditingController searchUsernameEditingController =
      TextEditingController();

  Future getChatRooms() async {
    // chatRoomsStream = await DatabaseMethods().getChatRooms();
    setState(() {});
  }

  onScreenLoaded() async {
    await getMyInfoFromSharedPreference();
    await getChatRooms();
  }

  @override
  void initState() {
    myName = "";
    myProfilePic = "";
    myProfilePic = "";
    myEmail = "";
    onScreenLoaded();
    super.initState();
  }

  getMyInfoFromSharedPreference() async {
    // get userdata
    onlineUser = FirebaseAuth.instance.currentUser!.uid;
    DocumentSnapshot userdoc =
        await usercollection.doc(FirebaseAuth.instance.currentUser!.uid).get();
    print("-----userdoc.data()------${userdoc.data()}");
    myName = (userdoc.data() as dynamic)[NMParameters.userName] ?? "";
    myProfilePic =
        (userdoc.data() as dynamic)[NMParameters.profilePic] ??
        NMParameters.defalutUserProfilePic;
    myUserName = myName;
    myEmail = (userdoc.data() as dynamic)[NMParameters.email] ?? "";
    setState(() {});
  }

  getChatRoomIdByUsernames(String a, String b) {
    if (a.substring(0, 1).codeUnitAt(0) > b.substring(0, 1).codeUnitAt(0)) {
      // ignore: unnecessary_string_escapes
      return "$b\_$a";
    } else {
      // ignore: unnecessary_string_escapes
      return "$a\_$b";
    }
  }

  Widget chatRoomsList() {
    final Map<int, String> month = {
      1: "Jan",
      2: "Feb",
      3: "Mar",
      4: "Apr",
      5: "May",
      6: "Jun",
      7: "Jul",
      8: "Aug",
      9: "Sep",
      10: "Oct",
      11: "Nov",
      12: "Dec",
    };
    /// 🔐 ensure user is loaded first
if (onlineUser == null || onlineUser.isEmpty) {
  return const Center(child: CircularProgressIndicator());
}

return StreamBuilder<QuerySnapshot>(
  stream: FirebaseFirestore.instance
      .collection(NMParameters.chatrooms)
      .where(NMParameters.users, arrayContains: onlineUser)
      .orderBy(NMParameters.lastMessageSendTs, descending: true)
      .snapshots(),
  builder: (context, snapshot) {
    /// loading from firestore
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }

    /// if error → don't kill UI
    if (snapshot.hasError) {
      debugPrint("CHAT LIST ERROR: ${snapshot.error}");
      return const Center(child: Text("No chats available"));
    }

    /// empty chats
    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
      return const Center(child: Text("No chats available"));
    }

    final chatDocs = snapshot.data!.docs;
    final currentUid = onlineUser;

    return ListView.builder(
      itemCount: chatDocs.length,
      itemBuilder: (context, index) {
        final ds = chatDocs[index];

        /// find other user id safely
        final ids = ds.id.split("_");
        final otherUserId =
            ids.firstWhere((id) => id != currentUid, orElse: () => "");

        if (otherUserId.isEmpty) return const SizedBox.shrink();

        /// one-time fetch of user (stable)
        return FutureBuilder<DocumentSnapshot>(
          future: FirebaseFirestore.instance
              .collection(NMParameters.users)
              .doc(otherUserId)
              .get(),
          builder: (context, userSnapshot) {
            if (userSnapshot.connectionState == ConnectionState.waiting) {
              return const ListTile(
                leading: CircleAvatar(),
                title: Text("Loading..."),
              );
            }

            if (!userSnapshot.hasData || !userSnapshot.data!.exists) {
              return ListTile(
                leading: const CircleAvatar(),
                title: const Text("Unknown user"),
                subtitle: Text(ds[NMParameters.lastMessage] ?? ""),
              );
            }

            final userData =
                userSnapshot.data!.data() as Map<String, dynamic>;

            return ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(
                  userData[NMParameters.profilePic] ??
                      NMParameters.defalutUserProfilePic,
                ),
              ),
              title: Text(userData[NMParameters.userName] ?? "Unknown"),
              subtitle: Text(ds[NMParameters.lastMessage] ?? ""),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatScreen(
                      otherUserId,
                      userData[NMParameters.userName],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  },
);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          NNavigationTitleStrings.directMessage,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: MyFonts.size20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              showSearch(context: context, delegate: ChatSearchBar());
            },
            icon: const Icon(Icons.add),
          ),
        ],
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
        elevation: 0.0,
        automaticallyImplyLeading: false,
      ),
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: chatRoomsList(),
      ),
    );
  }
}
