import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ChatScreen extends StatefulWidget {
  final Map currentUser;
  final Map otherUser;
  final String swapId;

  const ChatScreen({
    super.key,
    required this.currentUser,
    required this.otherUser,
    required this.swapId,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  List messages = [];
  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadMessages();
  }

  void loadMessages() async {
    var data = await ApiService.getMessages(widget.swapId);
    setState(() {
      messages = data;
    });
  }

  void sendMessage() async {
    if (controller.text.isEmpty) return;

    await ApiService.sendMessage(
      widget.swapId,
      widget.currentUser["id"].toString(),
      controller.text,
    );

    controller.clear();
    loadMessages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.otherUser["name"]),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, i) {
                var msg = messages[i];
                bool isMe =
                    msg["sender_id"].toString() == widget.currentUser["id"].toString();

                return Align(
                  alignment:
                      isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.all(8),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isMe ? Colors.blue : Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(msg["message"]),
                  ),
                );
              },
            ),
          ),

          // input
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: "Type message...",
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.send),
                onPressed: sendMessage,
              )
            ],
          )
        ],
      ),
    );
  }
}