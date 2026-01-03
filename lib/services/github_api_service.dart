import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/search_result.dart';
import '../models/follower.dart';

class GitHubApiService {
  static const String baseUrl = 'https://api.github.com';

  Future<SearchResult> searchUsers(String query) async {
    final url = Uri.parse('$baseUrl/search/users?q=${Uri.encodeComponent(query)}');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return SearchResult.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to search users: ${response.statusCode}');
    }
  }

  Future<User> getUserDetails(String username) async {
    final url = Uri.parse('$baseUrl/users/${Uri.encodeComponent(username)}');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return User.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load user details: ${response.statusCode}');
    }
  }

  Future<List<Follower>> getFollowers(String username) async {
    final url = Uri.parse('$baseUrl/users/${Uri.encodeComponent(username)}/followers');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Follower.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load followers: ${response.statusCode}');
    }
  }
}

