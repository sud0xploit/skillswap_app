import 'package:flutter/material.dart';
import 'package:skillswap_app/screens/chat_list_screen.dart';
import 'home_screen.dart';
import 'incoming_requests_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  final Map user;

  const MainScreen({super.key, required this.user});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  late List<Widget> screens;

  @override
  void initState() {
    super.initState();

    screens = [
      HomeScreen(user: widget.user),
      ChatListScreen(user: widget.user),
      ProfileScreen(user: widget.user),
    ];
  }

  void onTabTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],

      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 5)
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            navItem(Icons.home, "Home", 0),
            navItem(Icons.chat_bubble, "Messages", 1),
            navItem(Icons.person, "Profile", 2),
          ],
        ),
      ),
    );
  }

  Widget navItem(IconData icon, String label, int index) {
    bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () => onTabTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? Color(0xFF5B5B8A) : Colors.grey),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Color(0xFF5B5B8A) : Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}