import 'package:flutter/material.dart';
import 'package:skillswap_app/services/api_service.dart';
import 'package:skillswap_app/widgets/app_scaffold.dart';

class AddSkillScreen extends StatelessWidget {
  final title = TextEditingController();
  final desc = TextEditingController();
  final cat = TextEditingController();
  final api = ApiService();

  void save(BuildContext context) async {
    if (title.text.isEmpty || desc.text.isEmpty || cat.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Fill all fields")));
      return;
    }
    await api.addSkill(title.text, desc.text, cat.text);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: "Add Skill",
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          TextField(controller: title, decoration: const InputDecoration(labelText: "Title")),
          const SizedBox(height: 12),
          TextField(controller: desc, decoration: const InputDecoration(labelText: "Description")),
          const SizedBox(height: 12),
          TextField(controller: cat, decoration: const InputDecoration(labelText: "Category")),
          const SizedBox(height: 30),
          ElevatedButton.icon(onPressed: () => save(context), icon: const Icon(Icons.save), label: const Text("Save Skill"))
        ]),
      ),
    );
  }
}
