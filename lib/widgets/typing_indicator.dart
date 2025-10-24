import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class TypingIndicator extends StatelessWidget {
  const TypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SpinKitThreeBounce(color: Colors.grey, size: 20),
        SizedBox(width: 8),
        Text('Preparando respuesta…'),
      ],
    );
  }
}
