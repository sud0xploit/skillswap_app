import 'package:flutter/material.dart';
import '../services/api_service.dart';

class EditProfileScreen extends StatefulWidget {
  final Map profile;

  const EditProfileScreen({super.key, required this.profile});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController name;
  late TextEditingController bio;

  TextEditingController skillInput = TextEditingController();

  List<String> offer = [];
  List<String> learn = [];

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    name = TextEditingController(text: widget.profile["name"]);
    bio = TextEditingController(text: widget.profile["bio"] ?? "");

    offer = split(widget.profile["skills_offer"]);
    learn = split(widget.profile["skills_learn"]);
  }

  List<String> split(String? s) {
    if (s == null || s.isEmpty) return [];
    return s.split(",").map((e) => e.trim()).toList();
  }

  void addSkill(List<String> list) {
    String text = skillInput.text.trim();
    if (text.isNotEmpty && !list.contains(text)) {
      setState(() {
        list.add(text);
        skillInput.clear();
      });
    }
  }

  void removeSkill(List<String> list, String s) {
    setState(() => list.remove(s));
  }

  void save() async {
    setState(() => isLoading = true);

    await ApiService.updateProfile(
      widget.profile["id"].toString(),
      name.text,
      bio.text,
      offer,
      learn,
    );

    setState(() => isLoading = false);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Profile"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: name,
              decoration: InputDecoration(labelText: "Name"),
            ),

            SizedBox(height: 10),

            TextField(
              controller: bio,
              decoration: InputDecoration(labelText: "Bio"),
            ),

            SizedBox(height: 20),

            // OFFER SKILLS
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Skills I Offer"),
            ),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: skillInput,
                    decoration: InputDecoration(hintText: "Add skill"),
                  ),
                ),
                IconButton(
                  onPressed: () => addSkill(offer),
                  icon: Icon(Icons.add),
                )
              ],
            ),

            Wrap(
              spacing: 8,
              children: offer.map((s) {
                return Chip(
                  label: Text(s),
                  onDeleted: () => removeSkill(offer, s),
                );
              }).toList(),
            ),

            SizedBox(height: 20),

            // LEARN SKILLS
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Skills I Want to Learn"),
            ),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: skillInput,
                    decoration: InputDecoration(hintText: "Add skill"),
                  ),
                ),
                IconButton(
                  onPressed: () => addSkill(learn),
                  icon: Icon(Icons.add),
                )
              ],
            ),

            Wrap(
              spacing: 8,
              children: learn.map((s) {
                return Chip(
                  label: Text(s),
                  onDeleted: () => removeSkill(learn, s),
                );
              }).toList(),
            ),

            Spacer(),

            isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: save,
                    child: Text("Save"),
                  )
          ],
        ),
      ),
    );
  }
}