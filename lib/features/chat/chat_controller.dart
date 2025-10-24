import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../core/models.dart';
import 'chat_repository.dart';

class ChatController extends ChangeNotifier {
  final ChatRepository repository;
  List<Message> messages = [];
  bool loading = false;
  String? error;

  ChatController(this.repository);

  Future<void> send(String text) async {
    if (text.trim().isEmpty) return;

    messages.add(Message(role: 'user', content: text));
    loading = true;
    error = null;
    notifyListeners();

    try {
      final answer = await repository.ask(text, messages);
      messages.add(Message(role: 'assistant', content: answer));
      await saveHistory();
    } catch (e) {
      error = 'Error de conexión. Intenta nuevamente.';
    }

    loading = false;
    notifyListeners();
  }

  Future<void> saveHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = messages.map((m) => m.toJson()).toList();
    prefs.setString('chat_history', jsonEncode(jsonList));
  }

  Future<void> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('chat_history');
    if (raw != null) {
      final decoded = jsonDecode(raw) as List;
      messages = decoded.map((e) => Message(role: e['role'], content: e['content'])).toList();
      notifyListeners();
    }
  }
}