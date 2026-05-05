import '../../common_functions/common_imports.dart';

class NProfileIcon extends StatelessWidget {
  const NProfileIcon({
    super.key,
    required this.onPressed,
    required this.url,
    required this.uid,
  });

  final VoidCallback onPressed;
  final String url;
  final String uid;
  
  getProfilePic(String id) async {
    DocumentSnapshot data = await usercollection.doc(id).get();
    return (data.data() as dynamic)[NMParameters.profilePic];
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: getProfilePic(uid),
        builder: (context, snapshot) {
          return SizedBox(
            width: 60,
            height: 60,
            child: Stack(
              children: [
                Positioned(
                  left: 5,
                  child: InkWell(
                    onTap: onPressed,
                    child: Container(
                      width: 40,
                      height: 40,
                      padding: const EdgeInsets.all(1),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: Image(
                          image: NetworkImage(
                            (snapshot.data.toString() == "null")
                                ? NMParameters.defalutUserProfilePic
                                : snapshot.data.toString(),
                          ),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 18,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: Colors.pink,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Center(
                      child: Icon(Icons.add, color: Colors.white, size: 16),
                    ),
                  ),
                )
              ],
            ),
          );
        });
  }
}
