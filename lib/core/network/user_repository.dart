import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_profile.dart';

class UserRepository {
  static const String _baseUrl = 'https://fakestoreapi.com';

  Future<UserProfile> getUser(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/users/$id'));
    if (response.statusCode == 200) {
      return UserProfile.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    }
    throw Exception('Failed to load profile');
  }
}