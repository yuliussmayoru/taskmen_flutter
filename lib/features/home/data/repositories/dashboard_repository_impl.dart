import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/features/assignments/data/models/total_assignment_model.dart';
import 'package:taskmen/features/assignments/domain/entities/total_assignment_entity.dart';
import 'package:taskmen/features/home/data/models/product_focus_model.dart';
import 'package:taskmen/features/home/domain/entities/product_focus_entity.dart';
import 'package:taskmen/features/home/domain/repositories/dashboard_repository.dart';

import '../../../../core/utils/env_config.dart';
import '../../../../injection_container.dart';

final class DashboardRepositoryImpl implements DashboardRepository {
  final dio = sl<Dio>();
  final prefs = sl<SharedPreferences>();

  @override
  Future<Either<Failure, ProductFocusEntity>> getProductFocus({
    required DateTimeRange params,
  }) async {
    const endpoint = '/dashboard-product-focus';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        data: {
          {
            "start_date": DateFormat('yyyy-MM-dd').format(params.start),
            "end_date": DateFormat('yyyy-MM-dd').format(params.end),
          },
        },
        options: Options(headers: header),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = ProductFocusModel.fromJson(response.data);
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

  @override
  Future<Either<Failure, TotalAssignmentEntity>> getTotalAssignment() async {
    const endpoint = '/dashboard-total-assignment';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        options: Options(headers: header),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = TotalAssignmentModel.fromJson(response.data);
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
