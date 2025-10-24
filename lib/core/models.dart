class Message {
  final String role;
  final String content;

  Message({required this.role, required this.content});

  Map<String, String> toJson() => {'role': role, 'content': content};
}
