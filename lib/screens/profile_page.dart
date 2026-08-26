import 'package:flutter/material.dart';
import 'package:swifty_companion/models/user.dart';

class ProfilePage extends StatelessWidget {
  final User user;
  const ProfilePage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.login)),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Center(
            child: Image.network(
              user.imageUrl,
              width: 120,
              height: 120,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 120),
            )
          ),
          const SizedBox(height: 16),
          Center(child: Text(user.login)),
          Center(child: Text("Wallets: ${user.wallet}₳")),
          Center(child: Text("Ev P.: ${user.correctionPoint}")),
          Center(child: Text("Level: ${user.level?.toStringAsFixed(2) ?? "N/A"}")),
          const Divider(height: 32),
          const Text("Skills", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ...user.skills.map((skill) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${skill.name} — level ${skill.level.toStringAsFixed(2)}"),
                LinearProgressIndicator(value: skill.percentage / 100)
              ]
            )
          )),
          const Divider(height: 32),
          const Text("Projects", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ...user.projects.map((p) {
            Icon icon;
            if (p.validated == null) {
              icon = Icon(Icons.hourglass_bottom, color: Colors.orange);
            } else {
              icon = p.validated == true ? Icon(Icons.check_circle, color: Colors.green) : Icon(Icons.cancel, color: Colors.red);
            }
            return ListTile(
              title: Text(p.name),
              subtitle: Text(p.status),
              trailing: icon
            );
          })
        ]
      )
    );
  }
}