import 'dart:async';
import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/utils/env_config.dart';
import 'package:taskmen/features/login/data/models/login_model.dart';
import 'package:taskmen/features/login/domain/entities/login_entity.dart';
import 'package:taskmen/features/login/domain/repositories/auth_repository.dart';
import 'package:taskmen/features/login/domain/usecase/login_usecase.dart';
import 'package:taskmen/injection_container.dart';

class AuthRepositoryImpl implements AuthRepository {
  final dio = sl<Dio>();
  final prefs = sl<SharedPreferences>();

  @override
  Future<Either<Failure, LoginEntity>> login({
    required LoginParams params,
  }) async {
    const endpoint = '/login';
    try {
      final response = await dio.post(
        endpoint,
        data: jsonEncode({
          'username': params.username,
          'password': params.password,
        }),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = LoginModel.fromJson(response.data);
      await prefs.setString(tokenPrefsKey, data.data.token);
      await prefs.setString(roleTypePrefsKey, data.data.roleType);
      return Right(data);
    } on FormatException catch (e) {
      return Left(ServerFailure(e.message, 500));
    } on DioException catch (e) {
      final message = e.response?.data is Map
          ? e.response?.data['message']
          : e.message;
      return Left(ServerFailure(message ?? 'Unknown Error', 400));
    } catch (e) {
      return Left(ServerFailure(e.toString(), 500));
    }
  }
}
