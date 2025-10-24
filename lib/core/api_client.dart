import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio;

  ApiClient(String baseUrl)
      : dio = Dio(BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: Duration(seconds: 10),
        ));


  Future<String> sendMessage(String message, List<Map<String, String>> history) async {
    final response = await dio.post('/chat', data: {
      'message': message,
      'history': history,
    });
    return response.data['answer'];
  }

  Future<bool> healthCheck() async {
    try {
      final response = await dio.get('/health');
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}
