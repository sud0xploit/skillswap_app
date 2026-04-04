import 'package:flutter/material.dart';
import 'onboarding_step2.dart';

class OnboardingStep1 extends StatefulWidget {
  final Map user;
  const OnboardingStep1({super.key, required this.user});

  @override
  State<OnboardingStep1> createState() => _OnboardingStep1State();
}

class _OnboardingStep1State extends State<OnboardingStep1> {
  final TextEditingController location = TextEditingController();
  final TextEditingController skillInput = TextEditingController();

  List<String> offerSkills = [];

  void addSkill() {
    final text = skillInput.text.trim();
    if (text.isNotEmpty && !offerSkills.contains(text)) {
      setState(() {
        offerSkills.add(text);
        skillInput.clear();
      });
    }
  }

  void removeSkill(String s) {
    setState(() => offerSkills.remove(s));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Step 1")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Where do you live?"),
            const SizedBox(height: 10),
            TextField(
              controller: location,
              decoration: const InputDecoration(
                hintText: "Enter location",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),
            const Text("Skills you offer"),

            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: skillInput,
                    decoration: const InputDecoration(
                      hintText: "Type a skill (e.g. Flutter)",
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
              children: offerSkills.map((s) {
                return Chip(
                  label: Text(s),
                  deleteIcon: const Icon(Icons.close),
                  onDeleted: () => removeSkill(s),
                );
              }).toList(),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OnboardingStep2(
                        user: widget.user,
                        location: location.text,
                        offerSkills: offerSkills,
                      ),
                    ),
                  );
                },
                child: const Text("Next"),
              ),
            )
          ],
        ),
      ),
    );
  }
}