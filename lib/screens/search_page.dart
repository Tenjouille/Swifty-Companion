import 'package:flutter/material.dart';
import 'package:swifty_companion/screens/profile_page.dart';
import 'package:swifty_companion/services/api_service.dart';

class SearchPage extends StatefulWidget {
  final ApiService apiService;
  const SearchPage({super.key, required this.apiService});
  
  @override
  State<SearchPage> createState() => _SearchPage();
}

class _SearchPage extends State<SearchPage> {
  final controller = TextEditingController();
  String? error;
  bool loading = false;

  Future<void> search() async {
    setState(() { loading = true; error = null; });

    try {
      final user = await widget.apiService.getUser(controller.text.trim().toLowerCase());
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ProfilePage(user: user))
      );
    } on UserNotFoundException {
      setState(() => error = "Login Not Found");
    } on ApiException catch (e) {
      setState(() => error = e.message);
    } catch (e) {
      setState(() => error = "Network Failure");
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Swifty Companion")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Login",
                border: OutlineInputBorder()
              ),
              onSubmitted: (_) => search()
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: loading ? null : search, child: const Text("Search")),
            const SizedBox(height: 16),
            if (loading) const CircularProgressIndicator(),
            if (error != null) Text(error!, style: const TextStyle(color: Colors.red))
          ]
        )
      )
    );
  }
}