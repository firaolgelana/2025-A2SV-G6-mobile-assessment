import 'dart:convert';

import 'package:chat_app/core/utils/api_client_helper.dart';
import 'package:chat_app/features/auth/data/models/user_model.dart';
import 'package:chat_app/features/auth/domain/entities/user.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

abstract class AuthRemoteDataSource {
  Future<User> registerUser(User user);

  Future<User> loginUser(User user);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final String baseUrl =
      'https://g5-flutter-learning-path-be-tvum.onrender.com/api/v3/auth';
  final ApiClientHelper apiClientHelper;
  AuthRemoteDataSourceImpl({required this.apiClientHelper});

  @override
  Future<User> loginUser(User user) {
    final body = {'email': user.email, 'password': user.password};
    return apiClientHelper.post('$baseUrl/login', body).then((response) async {
      if (response.statusCode == 201) {
        final jsonData = json.decode(response.body);
        final token = jsonData['data']['access_token'];
        const storage = FlutterSecureStorage();
        storage.write(key: 'access_token', value: token);
        final url = Uri.parse(
          'https://g5-flutter-learning-path-be-tvum.onrender.com/api/v3/users/me',
        );
        final res = await http.get(
          url,
          headers: {
            'Authorization': 'Bearer $token',
            'Accept': 'application/json',
          },
        );
        if (res.statusCode == 200) {
          final data = json.decode(res.body);
          final userId = data['data']['_id'];
          storage.write(key: 'user_id', value: userId);
          return UserModel.fromJson(data);
        } else {
          throw Exception(
            'failed to fetch user data status code: ${res.statusCode}',
          );
        }
      }
      if (response.statusCode == 400) {
        throw Exception('Bad Request');
      }
      if (response.statusCode == 401) {
        throw Exception('Unauthorized');
      }
      if (response.statusCode >= 500) {
        throw Exception('Server Error');
      } else {
        throw Exception('Failed to login user');
      }
    });
  }

  @override
  Future<User> registerUser(User user) {
    final body = {
      'name': user.name,
      'email': user.email,
      'password': user.password,
    };
    return apiClientHelper.post('$baseUrl/register', body).then((response) {
      if (response.statusCode == 201) {
        return UserModel.fromJson(json.decode(response.body));
      }
      if (response.statusCode == 400) {
        throw Exception('Bad Request');
      }
      if (response.statusCode == 401) {
        throw Exception('Unauthorized');
      }
      if (response.statusCode >= 500) {
        throw Exception('Server Error');
      } else {
        throw Exception('Failed to register user');
      }
    });
  }
}
