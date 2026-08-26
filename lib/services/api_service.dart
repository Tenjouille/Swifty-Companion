import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:swifty_companion/auth.dart';
import 'package:swifty_companion/models/user.dart';

class ApiException implements Exception {
  final String message;
  ApiException(this.message);
}

class UserNotFoundException implements Exception {
  final String login;
  UserNotFoundException(this.login);
}

class ApiService {
  static const baseUrl = "https://api.intra.42.fr/v2";
  String aToken;
  String rToken;
  final AuthService auth = AuthService();

  ApiService({required this.aToken, required this.rToken});

  Future<User>  getUser(String login) async {
    var response = await http.get(
      Uri.parse("$baseUrl/users/$login"),
      headers: {"Authorization": "Bearer $aToken"}
    );
    if (response.statusCode == 401) {
      final (newAToken, newRToken) = await auth.refreshToken(rToken);
      if (newAToken == null || newRToken == null) {
        throw ApiException("Session Expired");
      }
      aToken = newAToken;
      rToken = newRToken;
      response = await http.get(
        Uri.parse("$baseUrl/users/$login"),
        headers: {"Authorization": "Bearer $aToken"}
      );
    }

    if (response.statusCode == 200) {
      return User.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 404) {
      throw (UserNotFoundException(login));
    } else {
      throw (ApiException("Error ${response.statusCode}"));
    }
  }
}