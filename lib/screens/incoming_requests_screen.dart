import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'chat_screen.dart';

class IncomingRequestsScreen extends StatefulWidget {
  final Map user;
  const IncomingRequestsScreen({super.key, required this.user});

  @override
  State<IncomingRequestsScreen> createState() =>
      _IncomingRequestsScreenState();
}

class _IncomingRequestsScreenState extends State<IncomingRequestsScreen> {
  List requests = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    var data =
        await ApiService.getIncomingRequests(widget.user["id"].toString());
    setState(() {
      requests = data;
      loading = false;
    });
  }

  void updateStatus(String id, String status) async {
    await ApiService.updateSwapStatus(id, status);
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Incoming Requests")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : requests.isEmpty
              ? Center(child: Text("No requests"))
              : ListView.builder(
                  itemCount: requests.length,
                  itemBuilder: (context, i) {
                    var r = requests[i];

                    return Card(
                      margin: EdgeInsets.all(10),
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(r["sender_name"],
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold)),
                            Text("Skill: ${r["skill"]}"),
                            Text(
                                "Date: ${r["scheduled_date"]} ${r["scheduled_time"]}"),
                            Text("Status: ${r["status"]}"),

                            SizedBox(height: 10),
          if (r["status"] == "pending")
            Row(
              children: [
                ElevatedButton(
                            onPressed: () async {
  await ApiService.updateSwapStatus(
      r["id"].toString(), "accepted");

  setState(() {
    requests.removeWhere((item) => item["id"] == r["id"]);
  });

  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => ChatScreen(
        currentUser: widget.user,
        otherUser: {
          "id": r["sender_id"],
          "name": r["sender_name"],
        },
        swapId: r["id"].toString(),
      ),
    ),
  );
},
 child: Text("Accept")
                  ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () =>
                      updateStatus(r["id"], "rejected"),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red),
                  child: Text("Reject"),
                ),
              ],
            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}