import 'dart:convert';

import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class AuthService {
  static String get clientId => dotenv.env['CLIENT_ID']!; 
  static String get clientSecret => dotenv.env['CLIENT_SECRET']!; 

  static const authorizeUrl = "https://api.intra.42.fr/oauth/authorize";
  static const tokenUrl     = "https://api.intra.42.fr/oauth/token";

  // Custom URL scheme: the OS hands this back to the app directly via the
  // CallbackActivity declared in AndroidManifest.xml — no local server,
  // no port to pin, nothing to register per-machine.
  static const callbackScheme = "swiftycompanion";
  static const redirectUri    = "$callbackScheme://callback";

  Future<(String?, String?)> login() async {
    late final String result;
    try {
      result = await FlutterWebAuth2.authenticate(
        url:
          "$authorizeUrl?response_type=code"
          "&client_id=$clientId"
          "&redirect_uri=${Uri.encodeComponent(redirectUri)}",
        callbackUrlScheme: callbackScheme,
        options: const FlutterWebAuth2Options(useWebview: false)
      );
    } catch (e) {
      return (null, null);
    }
    final uri = Uri.parse(result);
    final code = uri.queryParameters['code'];

    if (code == null) return (null, null);

    try {
      final response = await http.post(
        Uri.parse(tokenUrl),
        body: {
          "grant_type": "authorization_code",
          "client_id" : clientId,
          "client_secret": clientSecret,
          "code": code,
          "redirect_uri": redirectUri
        }
      );

      if (response.statusCode != 200) return (null, null);

      final data = jsonDecode(response.body);
      return (data["access_token"] as String?, data["refresh_token"] as String?);
    } catch (e) {
      return (null, null);
    }
  }

  Future<(String?, String?)> refreshToken(String refreshToken) async {
    try {
      final response = await http.post(
        Uri.parse(tokenUrl),
        body: {
          "grant_type": "refresh_token",
          "refresh_token": refreshToken,
          "client_id" : clientId,
          "client_secret": clientSecret
        }
      );

      if (response.statusCode != 200) return (null, null);

      final data = jsonDecode(response.body);
      return (data["access_token"] as String?, data["refresh_token"] as String?);
    } catch (e) {
      return (null, null);
    }
  }
}