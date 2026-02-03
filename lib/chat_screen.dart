import 'package:flutter/material.dart';


class ChatScreen extends StatefulWidget {
  final String contactName;
  ChatScreen({required this.contactName});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  static final Map<String, List<Map<String, dynamic>>> chatMessages = {};
  late List<Map<String, dynamic>> messages;
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    messages = chatMessages[widget.contactName] ?? [];
    chatMessages[widget.contactName] = messages;
  }

  void sendMessage() {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      messages.add({
        'text': text,
        'isMe': true,
        'time': DateTime.now(),
      });
    });
    controller.clear();
    Future.delayed(Duration(milliseconds: 600), () {
      autoReply();
    });
  }

  void autoReply() {
    if (messages.isEmpty) return;
    final lastMsg = messages.last['text'].toString().toLowerCase();
    String reply;
    if (lastMsg == 'halo') {
      reply = 'halo';
    } else if (lastMsg == 'ml ga sama kaia') {
      reply = 'ga dulu';
    } else if (lastMsg == 'kaia') {
      reply = 'skip dulu';
    } else {
      final replies = [
        "Hi!", "Apa kabar?", "Oke, noted.", "Siap!", "Terima kasih.", "Haha, lucu juga.", "Boleh, kapan?"
      ];
      reply = replies[messages.length % replies.length];
    }
    setState(() {
      messages.add({
        'text': reply,
        'isMe': false,
        'time': DateTime.now(),
      });
    });
  }

  Widget buildMessageBubble(Map<String, dynamic> msg) {
    final isMe = msg['isMe'] as bool;
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4, horizontal: 12),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        decoration: BoxDecoration(
          color: isMe ? Color(0xFF4F5BD5) : Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(isMe ? 16 : 0),
            bottomRight: Radius.circular(isMe ? 0 : 16),
          ),
        ),
        child: Text(
          msg['text'],
          style: TextStyle(
            color: isMe ? Colors.white : Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.deepPurpleAccent,
              child: Text(widget.contactName[0], style: TextStyle(color: Colors.white)),
            ),
            SizedBox(width: 12),
            Text(widget.contactName, style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4F5BD5), Color(0xFF962FBF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                reverse: false,
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  return buildMessageBubble(messages[index]);
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Type a message...",
                        hintStyle: TextStyle(color: Colors.white54),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.08),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Color(0xFF4F5BD5), Color(0xFF962FBF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: IconButton(
                      icon: Icon(Icons.send, color: Colors.white),
                      onPressed: sendMessage,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
