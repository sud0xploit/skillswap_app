import 'package:flutter/material.dart';
import '../services/api_service.dart';

class SwapRequestScreen extends StatefulWidget {
  final Map user;        // current user
  final Map otherUser;   // selected user
  final String skill;

  const SwapRequestScreen({
    super.key,
    required this.user,
    required this.otherUser,
    required this.skill,
  });

  @override
  State<SwapRequestScreen> createState() => _SwapRequestScreenState();
}

class _SwapRequestScreenState extends State<SwapRequestScreen> {
  String? selectedDate;
  String? selectedTime;

  Future pickDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      initialDate: DateTime.now(),
    );

    if (date != null) {
      setState(() {
        selectedDate = date.toString().split(" ")[0];
      });
    }
  }

  Future pickTime() async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() {
        selectedTime =
            "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";
      });
    }
  }

void sendRequest() async {
  if (selectedDate == null || selectedTime == null) return;

  var res = await ApiService.sendSwapRequest(
    widget.user["id"].toString(),
    widget.otherUser["id"].toString(),
    widget.skill,
    selectedDate!,
    selectedTime!,
  );

  print("API RESPONSE: $res");

  if (res["status"] == "success") {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Request Sent")),
    );

    Navigator.pop(context);
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(res["message"] ?? "Error")),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    Color primary = Color(0xFF5B5B8A);

    return Scaffold(
      appBar: AppBar(title: Text("Swap Request")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // 👤 USER CARD
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    widget.otherUser["name"],
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(widget.otherUser["location"] ?? ""),
                ],
              ),
            ),

            SizedBox(height: 20),

            // 📚 SKILL CARD
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 4)
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.skill,
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text("Instructor: ${widget.otherUser["name"]}"),
                  Text("Location: ${widget.otherUser["location"] ?? ""}"),
                ],
              ),
            ),

            SizedBox(height: 20),

            // ⏳ PENDING
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.info, color: Colors.orange),
                  SizedBox(width: 10),
                  Text("Pending Response"),
                ],
              ),
            ),

            SizedBox(height: 20),

            // 📅 DATE & TIME
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: pickDate,
                    child: Text(selectedDate ?? "Select Date"),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: pickTime,
                    child: Text(selectedTime ?? "Select Time"),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            // 🚀 BUTTON (FIXED)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (selectedDate == null || selectedTime == null)
                    ? null
                    : sendRequest,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      (selectedDate == null || selectedTime == null)
                          ? Colors.grey
                          : primary,
                  padding: EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(
                  "Send Swap Request",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}