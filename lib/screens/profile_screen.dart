import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'edit_profile_screen.dart';
import 'login_screen.dart';
import 'incoming_requests_screen.dart';

class ProfileScreen extends StatefulWidget {
  final Map user;
  const ProfileScreen({super.key, required this.user});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map profile = {};
  bool isLoading = true;


  void logout() {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (_) => LoginScreen()),
    (route) => false,
  );
}

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  void loadProfile() async {
    var data = await ApiService.getProfile(widget.user['id'].toString());
    setState(() {
      profile = data;
      isLoading = false;
    });
  }

  List<String> splitSkills(String? s) {
    if (s == null || s.isEmpty) return [];
    return s.split(",");
  }

  @override
  Widget build(BuildContext context) {
    Color primary = Color(0xFF5B5B8A);

    if (isLoading) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    List offer = splitSkills(profile["skills_offer"]);
    List learn = splitSkills(profile["skills_learn"]);

    return Scaffold(
      backgroundColor: Color(0xFFF5F5F7),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              // header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("My Profile", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditProfileScreen(profile: profile),
                        ),
                      );
                      loadProfile();
                    },
                    child: Text("Edit"),
                  )
                ],
              ),

              SizedBox(height: 20),

              CircleAvatar(
                radius: 40,
                child: Text(profile["name"][0]),
              ),

              SizedBox(height: 10),

              Text(profile["name"], style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text(profile["bio"] ?? ""),

              SizedBox(height: 20),

              // coins
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  statBox("Coins", profile["coins"].toString()),
                  statBox("Teaching", "0"),
                  statBox("Learning", "0"),
                ],
              ),

              SizedBox(height: 20),

              // offer skills
              alignTitle("Skills I Offer"),
              Wrap(
                spacing: 8,
                children: offer.map((s) => Chip(label: Text(s.trim()))).toList(),
              ),

              SizedBox(height: 20),

              // learn skills
              alignTitle("Skills I Want to Learn"),
              Wrap(
                spacing: 8,
                children: learn.map((s) => Chip(label: Text(s.trim()))).toList(),
              ),

             SizedBox(height: 20),

// 🔔 Incoming Requests Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => IncomingRequestsScreen(user: widget.user),
                    ),
                  );
                },
                icon: Icon(Icons.notifications),
                label: Text(
                  "Incoming Requests",
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF5B5B8A),
                  textStyle: TextStyle(color: Colors.white),
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

SizedBox(height: 10),

logoutButton(),
            ],
          ),
        ),
      ),
    );
  }

Widget statBox(String title, String value) {
  return Column(
    children: [
      Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      Text(title),
    ],
  );
}

Widget logoutButton() {
  return SizedBox(
    width: double.infinity,
    child: OutlinedButton.icon(
      onPressed: logout,
      icon: Icon(Icons.logout, color: Colors.red),
      label: Text("Logout", style: TextStyle(color: Colors.red)),
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 14),
        side: BorderSide(color: Colors.red),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    ),
  );
}

  Widget alignTitle(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(text, style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}