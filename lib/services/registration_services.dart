import 'dart:convert';

import 'package:http/http.dart' as http;

class RegistrationServices {
  static const String _baseUrl = 'https://api.wediscount.org/api/v1';

  Future<bool> registration(
    String username,
    String firstname,
    String lastname,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/Register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'userName': username,
        'password': password,
        'firstName': firstname,
        'lastName': lastname,
      }),
    );

    print('Status code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}
