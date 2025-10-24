import 'package:flutter/material.dart';

class InputBar extends StatefulWidget {
  final Function(String) onSend;
  final bool enabled;

  const InputBar({super.key, required this.onSend, required this.enabled});

  @override
  State<InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> {
  final controller = TextEditingController();

  void _submit() {
    final text = controller.text;
    if (text.trim().isEmpty) return;
    widget.onSend(text);
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: TextField(controller: controller)),
        IconButton(
          icon: Icon(Icons.send),
          onPressed: widget.enabled ? _submit : null,
        ),
      ],
    );
  }
}
