import '../../common_functions/common_imports.dart';

class HashtagPage extends StatefulWidget {
  const HashtagPage({Key? key}) : super(key: key);

  @override
  _HashtagPageState createState() => _HashtagPageState();
}

class _HashtagPageState extends State<HashtagPage> {
  final String description = Get.parameters[NMParameters.description].toString();
  final String vid = Get.parameters[NMParameters.vid].toString();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          Get.parameters[NMParameters.hashtag].toString(),
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
        elevation: 0.0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8.0),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black12),
                  borderRadius: BorderRadius.circular(5.0),
                ),
                child: Text(
                  description,
                  style: GoogleFonts.poppins(),
                ),
              ),
              const SizedBox(
                height: 10.0,
              ),
              Expanded(
                child: StreamBuilder(
                  stream: hashtagcollection
                      .doc(vid)
                      .collection(NMParameters.videoThumbnail)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    return SizedBox(
                      // height: MediaQuery.of(context).size.height * 0.80,
                      child: GridView.builder(
                        itemCount: (snapshot.data as dynamic).docs.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 4.0,
                          mainAxisSpacing: 8.0,
                          childAspectRatio: 0.6,
                        ),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          DocumentSnapshot vds = (snapshot.data as dynamic).docs[index];
                          print("----dddddddd---${vds[NMParameters.videoId]}");
                          return InkWell(
                            onTap: () {
                              Get.toNamed(Routes.singlevideo,
                                  parameters: {NMParameters.vid: vds[NMParameters.videoId]});
                            },
                            child: Container(
                              height: 150,
                              // width: 80,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.0),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    vds[NMParameters.thumbnailImage],
                                  ),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
