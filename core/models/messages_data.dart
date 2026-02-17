class Message {
  final String sender;
  final String content;
  final String time;
  final bool isAnonymous;

  Message({
    required this.sender,
    required this.content,
    required this.time,
    required this.isAnonymous,
  });
}