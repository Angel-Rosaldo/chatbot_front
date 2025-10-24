import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/api_client.dart';
import 'features/chat/chat_controller.dart';
import 'features/chat/chat_repository.dart';
import 'features/chat/chat_screen.dart';

void main() {
  const baseUrl = 'http://10.0.2.2:8000';
  final client = ApiClient(baseUrl);
  final repository = ChatRepository(client);

  runApp(
    ChangeNotifierProvider(
      create: (_) => ChatController(repository)..loadHistory(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chatbot RAG',
      themeMode: ThemeMode.system,
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      debugShowCheckedModeBanner: false,
      home: ChatScreen(),
    );
  }
}
