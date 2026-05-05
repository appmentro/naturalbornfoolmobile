import 'package:flutter/cupertino.dart';
import 'package:naturalbornfoolmobile/common_functions/common_imports.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // get onlineuser

  List pageoptions = [
    const VideoPage(),
    const SearchPage(),
    const AddVideoPage(),
    const MessagePage(),
    ProfilePage(FirebaseAuth.instance.currentUser!.uid)
  ];

  int page = 0;
  customicon() {
    return SizedBox(
      width: 50,
      height: 40,
      child: Stack(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 10),
            width: 50,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 250, 45, 108),
              borderRadius: BorderRadius.circular(40),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 10),
            width: 50,
            decoration: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          Center(
            child: Container(
              height: double.infinity,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(CupertinoIcons.add, size: 20),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pageoptions[page],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            page = index;
          });
        },
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.black,
        currentIndex: page,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home, size: 30),
            label: "Home",
          ),
          const BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.search, size: 30),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: customicon(),
            label: "",
          ),
          const BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.chat_bubble_text, size: 30),
            label: "Messages",
          ),
          const BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person, size: 30),
            label: "Profile",
          )
        ],
      ),
    );
  }
}
