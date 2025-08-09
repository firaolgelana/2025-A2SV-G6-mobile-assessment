import 'package:chat_app/core/error/failure.dart';
import 'package:chat_app/core/network/network_info.dart';
import 'package:chat_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:chat_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:chat_app/features/auth/domain/entities/user.dart';
import 'package:chat_app/features/auth/domain/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

class UserRepositoryImpl implements UserRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final NetworkInfo networkInfo;
  UserRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });


  @override
  Future<Either<Failure, User>> loginUser(User user) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      try {
        final loggedInUser = await remoteDataSource.loginUser(user);
        await localDataSource.cacheUserData([loggedInUser]);
        return Right(loggedInUser);
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      try {
        final user = await localDataSource.getCachedUserData();
        return Right(user.first);
      } catch (e) {
        return Left(CacheFailure(message: e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, User>> logoutUser() async {
    try {
      final user = await localDataSource.getCachedUserData();
      await localDataSource.clearUserData();
      return Right(user.first);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to logout user'));
    }
  }

  @override
  Future<Either<Failure, User>> registerUser(User user) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      try {
        final registeredUser = await remoteDataSource.registerUser(user);
        await localDataSource.cacheUserData([registeredUser]);
        return Right(registeredUser);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return Left(NetworkFailure(message: 'No internet connection'));
    }
  }

}
