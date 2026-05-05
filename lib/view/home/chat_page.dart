import 'package:naturalbornfoolmobile/services/chat/chat_api_service.dart';
import 'package:random_string/random_string.dart';
import '../../common_functions/common_imports.dart';

class ChatScreen extends StatefulWidget {
  final String chatWithUsername, name;
  // ignore: use_key_in_widget_constructors
  const ChatScreen(this.chatWithUsername, this.name);
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  String chatRoomId = "", messageId = "";
  // late Stream messageStream;
  late String myName, myProfilePic, myUserName, myEmail;
  TextEditingController messageTextEdittingController = TextEditingController();

  @override
  void initState() {
    myName = "";
    myProfilePic = "";
    myProfilePic = "";
    myEmail = "";
    doThisOnLaunch();
    super.initState();
  }

  getMyInfoFromSharedPreference() async {
    DocumentSnapshot userdoc =
        await usercollection.doc(FirebaseAuth.instance.currentUser?.uid).get();
    myName = (userdoc.data() as dynamic)[NMParameters.userName];
    myProfilePic = (userdoc.data() as dynamic)[NMParameters.profilePic];
    myUserName = FirebaseAuth.instance.currentUser!.uid;
    myEmail = (userdoc.data() as dynamic)[NMParameters.email];
    chatRoomId = await getChatRoomIdByUsernames(widget.chatWithUsername, myUserName);
  }

  // Get Users Mesage ---
  getChatRoomIdByUsernames(String a, String b) {
    if (a.substring(0, 1).codeUnitAt(0) > b.substring(0, 1).codeUnitAt(0)) {
      // ignore: unnecessary_string_escapes
      return "$b\_$a";
    } else {
      // ignore: unnecessary_string_escapes
      return "$a\_$b";
    }
  }

  // Send Mesage ---
  addMessage(bool sendClicked) {
    if (messageTextEdittingController.text != "") {
      String message = messageTextEdittingController.text;
      var lastMessageTs = DateTime.now();
      Map<String, dynamic> messageInfoMap = {
        NMParameters.message: message,
        NMParameters.sendBy: myUserName,
        NMParameters.ts: lastMessageTs,
        NMParameters.imgUrl: myProfilePic,
      };
      //messageId
      if (messageId == "") {
        messageId = randomAlphaNumeric(12);
      }
      DatabaseMethods().addMessage(chatRoomId, messageId, messageInfoMap).then((value) {
        Map<String, dynamic> lastMessageInfoMap = {
          NMParameters.lastMessage: message,
          NMParameters.lastMessageSendTs: lastMessageTs,
          NMParameters.lastMessageSendBy: myUserName,
        };

        DatabaseMethods().updateLastMessageSend(chatRoomId, lastMessageInfoMap);

        if (sendClicked) {
          // remove the text in the message input field
          messageTextEdittingController.text = "";
          // make message id blank to get regenerated on next message send
          messageId = "";
        }
      });
    }
  }

  Widget chatMessageTile(String message, bool sendByMe) {
    return Row(
      mainAxisAlignment: sendByMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        Flexible(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(24),
                bottomRight: sendByMe ? const Radius.circular(0) : const Radius.circular(24),
                topRight: const Radius.circular(24),
                bottomLeft: sendByMe ? const Radius.circular(24) : const Radius.circular(0),
              ),
              color: sendByMe ? Colors.purple : const Color(0xFFD9D9D9),
            ),
            padding: const EdgeInsets.all(16),
            child: Text(
              message,
              style: GoogleFonts.poppins(color: sendByMe ? Colors.white : Colors.black),
            ),
          ),
        ),
      ],
    );
  }

  Widget chatMessages() {
    return chatRoomId != null && chatRoomId != ''
        ? StreamBuilder(
          stream:
              FirebaseFirestore.instance
                  .collection(NMParameters.chatrooms)
                  .doc(chatRoomId)
                  .collection(NMParameters.chats)
                  .orderBy(NMParameters.ts, descending: true)
                  .snapshots(),
          builder: (context, snapshot) {
            return snapshot.hasData
                ? ListView.builder(
                  padding: const EdgeInsets.only(bottom: 70, top: 16),
                  itemCount: (snapshot.data as dynamic).docs.length,
                  reverse: true,
                  itemBuilder: (context, index) {
                    DocumentSnapshot ds = (snapshot.data as dynamic).docs[index];
                    return chatMessageTile(
                      ds[NMParameters.message],
                      myUserName == ds[NMParameters.sendBy],
                    );
                  },
                )
                : const Center(child: CircularProgressIndicator());
          },
        )
        : Container();
  }

  getAndSetMessages() async {
    // messageStream = await DatabaseMethods().getChatRoomMessages(chatRoomId);
    setState(() {});
  }

  doThisOnLaunch() async {
    await getMyInfoFromSharedPreference();
    getAndSetMessages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.name,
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
      body: SafeArea(
        child: Stack(
          children: [
            chatMessages(),
            Container(
              alignment: Alignment.bottomCenter,
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.purple, width: 2),
                          borderRadius: BorderRadius.circular(100.0),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: TextFormField(
                          controller: messageTextEdittingController,
                          keyboardType: TextInputType.multiline,
                          maxLines: null,
                          minLines: 1,
                          style: const TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Type a message",
                            hintStyle: GoogleFonts.poppins(color: Colors.black),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(left: 5.0),
                      padding: const EdgeInsets.only(left: 8.0),
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: InkWell(
                        onTap: () {
                          addMessage(true);
                        },
                        child: const Center(child: Icon(Icons.send, color: Colors.white, size: 30)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
