import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:swifty_companion/screens/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const SwiftyCompanion());
}

class SwiftyCompanion extends StatelessWidget {
  const SwiftyCompanion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const LoginPage()
    );
  }
}
