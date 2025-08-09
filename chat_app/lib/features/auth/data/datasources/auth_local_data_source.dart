import 'dart:convert';

import 'package:chat_app/core/error/exceptions.dart';
import 'package:chat_app/features/auth/data/models/user_model.dart';
import 'package:chat_app/features/auth/domain/entities/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUserData(List<User> users);

  Future<List<User>> getCachedUserData();

  Future<void> clearUserData();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;
  AuthLocalDataSourceImpl({required this.sharedPreferences});
  @override
  Future<void> cacheUserData(List<User> users) async {
    final jsonList = users
        .map((user) => json.encode((user as UserModel).toJson()))
        .toList();
    final success = await sharedPreferences.setStringList(
      'CachedUserData',
      jsonList,
    );
    if (!success) throw CacheException();
    return;
  }

  @override
  Future<void> clearUserData() async {
    final success = await sharedPreferences.remove('cachedUserData');
    if (!success) throw CacheException();
    return;
  }

  @override
  Future<List<User>> getCachedUserData() {
    final jsonList = sharedPreferences.getStringList('cachedUserData');
    if (jsonList == null) throw CacheException();
    final userData = jsonList
        .map((jsonStr) => UserModel.fromJson(json.decode(jsonStr)))
        .toList();
    return Future.value(userData);
  }
}
