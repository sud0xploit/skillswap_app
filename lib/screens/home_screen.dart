import 'package:flutter/material.dart';
import 'package:skillswap_app/screens/swap_request_screen.dart';
import '../services/api_service.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final Map user;

  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List users = [];
  bool isLoading = true;
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  // 🔥 Fetch users from API
  void fetchUsers([String search = ""]) async {
  var data = await ApiService.getUsers(
    widget.user['id'].toString(),
    search,
  );

  setState(() {
    users = data;
    isLoading = false;
  });
}

  @override
  Widget build(BuildContext context) {
    Color primary = const Color(0xFF5B5B8A);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔝 Top Bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Icon(Icons.nightlight_round),
                        Row(
                          children: [
                            const Icon(Icons.notifications_none),
                            const SizedBox(width: 10),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ProfileScreen(user: widget.user),
                                  ),
                                );
                              },
                              child: CircleAvatar(
                                backgroundColor: primary,
                                child: const Icon(Icons.person,
                                    color: Colors.white),
                              ),
                            )
                          ],
                        )
                      ],
                    ),

                    const SizedBox(height: 20),

                    // 👋 Greeting
                    Text(
                      "Hello, ${widget.user['name']} 👋",
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const Text("Find people to swap skills with"),

                    const SizedBox(height: 20),

                    // 🔍 Search Bar
                    TextField(
                      controller: searchController,
                      onChanged: (value) {
                        fetchUsers(value); // 🔥 live search
                      },
                      decoration: InputDecoration(
                        hintText: "Search skills or users...",
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Available Users",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 10),

                    // 📜 Users List
                    Expanded(
                      child: users.isEmpty
                          ? const Center(child: Text("No users found"))
                          : ListView.builder(
                              itemCount: users.length,
                              itemBuilder: (context, index) {
                                return buildUserCard(users[index]);
                              },
                            ),
                    )
                  ],
                ),
              ),
            ),
    );
  }

  // 🔥 User Card UI
  Widget buildUserCard(dynamic user) {
    Color primary = const Color(0xFF5B5B8A);

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 👤 Name
          Text(
            user["name"] ?? "No name",
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold),
          ),

          // 📍 Location
          Text(user["location"] ?? "No location"),

          const SizedBox(height: 8),

          // 🧠 Skills
       Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Offers: ${user["skills_offer"] ?? "None"}",
      style: TextStyle(fontSize: 13),
    ),
    SizedBox(height: 4),
    Text(
      "Wants: ${user["skills_learn"] ?? "None"}",
      style: TextStyle(fontSize: 13, color: Colors.grey),
    ),

    SizedBox(height: 12),

    // 🔥 REQUEST SWAP BUTTON
    SizedBox(
      width: double.infinity,
      child: ElevatedButton(
       onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => SwapRequestScreen(
        user: widget.user,
        otherUser: user,
        skill: user["skills_offer"], // 🔥 send skills
      ),
    ),
  );
},
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF5B5B8A),
          padding: EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        
        child: Text(
          "Request Swap",
          style: TextStyle(color: Colors.white),
        ),
      ),
    )
  ],
)

        ],
      ),
    );
  }
}