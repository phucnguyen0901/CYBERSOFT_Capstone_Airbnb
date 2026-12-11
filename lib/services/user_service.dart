import 'package:airbnb_cybersoft/models/user_model.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

import 'package:http/http.dart';

final apiDomain = dotenv.env['API_DOMAIN_URL'];
final token = dotenv.env['CYBERSOFT_TOKEN'] ?? '';

class UserService {
  static Future<UserResponse> getUserInfoByID(int id) async {
    final url = Uri.parse('$apiDomain/api/users/$id');

    try {
      final response = await http.get(
        url,
        headers: {'Content-Type': 'application/json', 'tokenCybersoft': token},
      );
      if (response.statusCode == 200) {
        var resBody = jsonDecode(response.body);
        UserResponse result = UserResponse.fromMap(resBody);
        return result;
      } else {
        throw Exception(
          'Failed: HTTP ${response.statusCode}; response: ${response.body}',
        );
      }
    } catch (err) {
      throw Exception(err);
    }
  }

  static Future<UserResponse> updateUser(
    int id,
    Map<String, dynamic> updateData,
  ) async {
    final url = Uri.parse('$apiDomain/api/users/$id');

    try {
      final response = await http.put(
        url,
        headers: {'Content-Type': 'application/json', 'tokenCybersoft': token},
        body: jsonEncode(updateData),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        var resBody = jsonDecode(response.body);
        UserResponse result = UserResponse.fromMap(resBody);
        return result;
      } else {
        throw Exception(
          'Failed: HTTP ${response.statusCode}; response: ${response.body}',
        );
      }
    } catch (err) {
      throw Exception(err);
    }
  }

  static Future<void> uploadAvatar({
    required String accessToken,
    required String imagePath,
  }) async {
    final url = Uri.parse('$apiDomain/api/users/upload-avatar');

    try {
      var request = http.MultipartRequest('POST', url);
      request.headers.addAll({'token': accessToken, 'tokenCybersoft': token});
      request.files.add(
        await http.MultipartFile.fromPath(
          'formFile',
          imagePath,
          contentType: MediaType('image', 'jpeg'),
        ),
      );

      final response = await request.send();
      if (response.statusCode == 200 || response.statusCode == 201) {
        await response.stream.bytesToString();
      } else {
        throw Exception(
          'Failed: HTTP ${response.statusCode}; response: ${await response.stream.bytesToString()}',
        );
      }
    } catch (err) {
      throw Exception(err);
    }
  }
}
