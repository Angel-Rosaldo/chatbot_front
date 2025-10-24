import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/message_bubble.dart';
import '../../widgets/input_bar.dart';
import '../../widgets/typing_indicator.dart';
import 'chat_controller.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ChatController>();

    // Mostrar error como SnackBar si existe
    if (controller.error != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(controller.error!)),
        );
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chatbot RAG'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Historial de mensajes
            Expanded(
              child: ListView.builder(
                reverse: true,
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final reversedIndex = controller.messages.length - 1 - index;
                  final msg = controller.messages[reversedIndex];
                  return MessageBubble(role: msg.role, content: msg.content);
                },
              ),
            ),

            // Indicador de carga
            if (controller.loading) const TypingIndicator(),

            // Barra de entrada
            InputBar(
              onSend: controller.send,
              enabled: !controller.loading,
            ),
          ],
        ),
      ),
    );
  }
}
