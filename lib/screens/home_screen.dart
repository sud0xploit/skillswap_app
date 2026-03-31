import 'package:flutter/material.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  final Map user;

  const HomeScreen({super.key, required this.user});
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List skills = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchSkills();
  }

  void fetchSkills() async {
    var data = await ApiService.getSkills();
    setState(() {
      skills = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    Color primary = Color(0xFF5B5B8A);

    return Scaffold(
      backgroundColor: Color(0xFFF5F5F7),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : SafeArea(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔝 Top Bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.nightlight_round),
                        Row(
                          children: [
                            Icon(Icons.notifications_none),
                            SizedBox(width: 10),
                            CircleAvatar(
                              backgroundColor: primary,
                              child: Icon(Icons.person, color: Colors.white),
                            )
                          ],
                        )
                      ],
                    ),

                    SizedBox(height: 20),

                    // 👋 Greeting
                    Text(
                      "Hello, ${widget.user['name']} 👋",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    Text("What skill will you explore today?"),

                    SizedBox(height: 20),

                    // 🔍 Search
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Search for skills...",
                        prefixIcon: Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    // 🔥 Categories (Static UI)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildCategory("Technology", Colors.blue),
                        buildCategory("Creative", Colors.purple),
                        buildCategory("Business", Colors.orange),
                        buildCategory("Health", Colors.green),
                      ],
                    ),

                    SizedBox(height: 20),

                    Text(
                      "Popular Skills",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),

                    SizedBox(height: 10),

                    // 📜 Skill List
                    Expanded(
                      child: ListView.builder(
                        itemCount: skills.length,
                        itemBuilder: (context, index) {
                          return buildCard(skills[index]);
                        },
                      ),
                    )
                  ],
                ),
              ),
            ),
    );
  }

  Widget buildCategory(String name, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(name),
    );
  }

  Widget buildCard(dynamic skill) {
    Color primary = Color(0xFF5B5B8A);

    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            skill["skill_name"],
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text("by ${skill["creator_name"]}"),

          SizedBox(height: 8),

          Text(
            skill["description"] ?? "",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: 10),

          Row(
            children: [
              Icon(Icons.star, color: Colors.orange, size: 16),
              Text(skill["rating"].toString()),

              SizedBox(width: 10),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(skill["level"]),
              ),

              Spacer(),

              Text("${skill["coins"]} coins"),
            ],
          ),

          SizedBox(height: 10),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text("Request Swap"),
            ),
          )
        ],
      ),
    );
  }
}