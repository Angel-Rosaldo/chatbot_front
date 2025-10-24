import '../../core/api_client.dart';
import '../../core/models.dart';

class ChatRepository {
  final ApiClient client;

  ChatRepository(this.client);

  Future<String> ask(String message, List<Message> history) {
    return client.sendMessage(message, history.map((m) => m.toJson()).toList());
  }
}
