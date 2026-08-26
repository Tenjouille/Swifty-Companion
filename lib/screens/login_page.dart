import 'package:flutter/material.dart';
import 'package:swifty_companion/auth.dart';
import 'package:swifty_companion/screens/search_page.dart';
import 'package:swifty_companion/services/api_service.dart';



class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPage();
}

class _LoginPage extends State<LoginPage> {
  final auth = AuthService();
  String  errMsg = '';

  Future<void> login() async {
    final (access, refresh) = await auth.login();

    if (access == null || refresh == null) {
      setState(() {
        errMsg = "Connection failed";
      });
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SearchPage(apiService: ApiService(aToken: access, rToken: refresh)))
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Swifty Companion")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: login,
              child: const Text('Login')
            ),
            const SizedBox(height: 20),
            Text(errMsg)
          ],
        ),
      )
    );
  }
}