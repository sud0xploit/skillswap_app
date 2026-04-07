import 'package:flutter/material.dart';
import '../services/api_service.dart';

class EditProfileScreen extends StatefulWidget {
  final Map profile;

  const EditProfileScreen({super.key, required this.profile});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController bioController = TextEditingController();

  TextEditingController offerController = TextEditingController();
  TextEditingController learnController = TextEditingController();

  List<String> offerSkills = [];
  List<String> learnSkills = [];

  @override
  void initState() {
    super.initState();

    nameController.text = widget.profile["name"] ?? "";
    bioController.text = widget.profile["bio"] ?? "";

    offerSkills = split(widget.profile["skills_offer"]);
    learnSkills = split(widget.profile["skills_learn"]);
  }

  List<String> split(String? s) {
    if (s == null || s.isEmpty) return [];
    return s.split(",");
  }

  void addOfferSkill() {
    if (offerController.text.isNotEmpty) {
      setState(() {
        offerSkills.add(offerController.text.trim());
        offerController.clear();
      });
    }
  }

  void addLearnSkill() {
    if (learnController.text.isNotEmpty) {
      setState(() {
        learnSkills.add(learnController.text.trim());
        learnController.clear();
      });
    }
  }

  void saveProfile() async {
    await ApiService.updateProfile(
      widget.profile["id"].toString(),
      nameController.text,
      bioController.text,
      offerSkills,
      learnSkills,
    );

    Navigator.pop(context);
  }

  Widget skillChip(String skill, List list) {
    return Chip(
      label: Text(skill),
      deleteIcon: Icon(Icons.close),
      onDeleted: () {
        setState(() {
          list.remove(skill);
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: Text("Edit Profile")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // NAME
              Text("Name"),
              TextField(
                controller: nameController,
              ),

              SizedBox(height: 20),

              // BIO
              Text("Bio"),
              TextField(
                controller: bioController,
              ),

              SizedBox(height: 20),

              // SKILLS OFFER
              Text("Skills I Offer"),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: offerController,
                      decoration: InputDecoration(hintText: "Add skill"),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.add),
                    onPressed: addOfferSkill,
                  )
                ],
              ),

              Wrap(
                spacing: 8,
                children: offerSkills
                    .map((s) => skillChip(s, offerSkills))
                    .toList(),
              ),

              SizedBox(height: 20),

              // SKILLS LEARN
              Text("Skills I Want to Learn"),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: learnController,
                      decoration: InputDecoration(hintText: "Add skill"),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.add),
                    onPressed: addLearnSkill,
                  )
                ],
              ),

              Wrap(
                spacing: 8,
                children: learnSkills
                    .map((s) => skillChip(s, learnSkills))
                    .toList(),
              ),

              SizedBox(height: 30),

              // SAVE BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: saveProfile,
                  child: Text("Save"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}