import 'package:dio/dio.dart';

class VideoService {
  final String apiKey = 'https://muse.ai/api/files/delete';
  // final String baseurl = ''; 
  Future deleteVideo(String videoId) async {
    final String deleteUrl = '$apiKey/$videoId';
    Dio dio = Dio();
    try {
      Response response = await dio.delete(
        deleteUrl,
        options: Options(headers: {
          "accept": "*/*",
          "key": apiKey,
        }),
      );
      if (response.statusCode == 200) {
        print('Video deleted successfully');
      } else {
        print('Failed to delete video: ${response.statusCode}');
      }
    } catch (e) {
      print('Error deleting video: $e');
    }
  }
}
