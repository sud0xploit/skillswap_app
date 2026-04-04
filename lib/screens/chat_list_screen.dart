import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'chat_screen.dart';

class ChatListScreen extends StatefulWidget {
  final Map user;
  const ChatListScreen({super.key, required this.user});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  List chats = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadChats();
  }

  void loadChats() async {
    var data = await ApiService.getChats(widget.user["id"].toString());
    setState(() {
      chats = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Messages")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : chats.isEmpty
              ? Center(child: Text("No chats yet"))
              : ListView.builder(
                  itemCount: chats.length,
                  itemBuilder: (context, i) {
                    var c = chats[i];

                    return ListTile(
                      leading: CircleAvatar(
                        child: Text(c["name"][0]),
                      ),
                      title: Text(c["name"]),
                      subtitle: Text(c["last_message"] ?? ""),
                      trailing: Text(c["time"] ?? ""),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ChatScreen(
                              currentUser: widget.user,
                              otherUser: {
                                "id": c["user_id"],
                                "name": c["name"],
                              },
                              swapId: c["swap_id"].toString(),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
    );
  }
}