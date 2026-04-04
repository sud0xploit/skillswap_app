import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'home_screen.dart';

class OnboardingStep2 extends StatefulWidget {
  final Map user;
  final String location;
  final List<String> offerSkills;

  const OnboardingStep2({
    super.key,
    required this.user,
    required this.location,
    required this.offerSkills,
  });

  @override
  State<OnboardingStep2> createState() => _OnboardingStep2State();
}

class _OnboardingStep2State extends State<OnboardingStep2> {
  final TextEditingController skillInput = TextEditingController();
  List<String> learnSkills = [];
  bool isLoading = false;

  void addSkill() {
    final text = skillInput.text.trim();
    if (text.isNotEmpty && !learnSkills.contains(text)) {
      setState(() {
        learnSkills.add(text);
        skillInput.clear();
      });
    }
  }

  void removeSkill(String s) {
    setState(() => learnSkills.remove(s));
  }

  void submit() async {
    setState(() => isLoading = true);

    await ApiService.completeOnboarding(
      widget.user['id'].toString(),
      widget.location,
      widget.offerSkills,
      learnSkills,
    );

    setState(() => isLoading = false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomeScreen(user: widget.user),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Step 2")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Skills you want to learn"),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: skillInput,
                    decoration: const InputDecoration(
                      hintText: "Type a skill (e.g. Python)",
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => addSkill(),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: addSkill,
                  icon: const Icon(Icons.add_circle, size: 32),
                )
              ],
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 8,
              children: learnSkills.map((s) {
                return Chip(
                  label: Text(s),
                  deleteIcon: const Icon(Icons.close),
                  onDeleted: () => removeSkill(s),
                );
              }).toList(),
            ),

            const Spacer(),

            isLoading
                ? const Center(child: CircularProgressIndicator())
                : SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: submit,
                      child: const Text("Finish"),
                    ),
                  )
          ],
        ),
      ),
    );
  }
}