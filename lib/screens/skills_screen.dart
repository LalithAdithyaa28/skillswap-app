import 'package:flutter/material.dart';
import 'package:skillswap_app/services/api_service.dart';
import 'add_skill_screen.dart';
import 'login_screen.dart';
import 'package:skillswap_app/widgets/app_scaffold.dart';

class SkillsScreen extends StatefulWidget {
  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  final api = ApiService();
  List skills = [];
  bool loading = true;
  String query = "";

  void loadSkills() async {
    final data = await api.getSkills();
    setState(() {
      skills = data;
      loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    loadSkills();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = skills.where((s) => s['title'].toLowerCase().contains(query.toLowerCase())).toList();

    return AppScaffold(
      title: "Explore Skills",
      actions: [
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () {
            ApiService.token = null;
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen()));
          },
        )
      ],
      floating: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text("Add"),
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => AddSkillScreen()));
          loadSkills();
        },
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: "Search skills"),
                  onChanged: (v) => setState(() => query = v),
                ),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? const Center(child: Text("No skills found"))
                    : ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: filtered.length,
                        itemBuilder: (_, i) {
                          final s = filtered[i];
                          return Card(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            child: ListTile(
                              leading: const CircleAvatar(child: Icon(Icons.star)),
                              title: Text(s['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Text(s['description']),
                              trailing: Chip(label: Text(s['category'])),
                            ),
                          );
                        },
                      ),
              )
            ]),
    );
  }
}
