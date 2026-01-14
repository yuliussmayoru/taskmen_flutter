import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/features/attendance/data/models/attendance_model.dart';
import 'package:taskmen/features/attendance/domain/entities/attendance_entity.dart';
import 'package:taskmen/features/checkin_visit/data/models/visit_model.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/report/domain/repositories/report_repository.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../core/utils/env_config.dart';

final class ReportRepositoryImpl implements ReportRepository {
  final dio = sl<Dio>();
  final prefs = sl<SharedPreferences>();

  @override
  Future<Either<Failure, AttendanceCollectionEntity>> getAttendanceReport({
    required DateTimeRange params,
  }) async {
    const endpoint = '/report-attendances';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        data: {
          'start_date': DateFormat('yyyy-MM-dd').format(params.start),
          'end_date': DateFormat('yyyy-MM-dd').format(params.end),
        },
        options: Options(headers: header),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = AttendanceCollectionModel.fromJson(response.data);
      return Right(data);
    } on DioException catch (e) {
      final message = e.response?.data is Map
          ? e.response?.data['message']
          : e.message;
      return Left(ServerFailure(message ?? 'Unknown Error', 400));
    } on FormatException catch (e) {
      return Left(ServerFailure(e.message, 500));
    } catch (e) {
      return Left(ServerFailure(e.toString(), 500));
    }
  }

  @override
  Future<Either<Failure, VisitEntity>> getVisitReport({
    required DateTimeRange params,
  }) async {
    const endpoint = '/report-visit';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        data: {
          'start_date': DateFormat('yyyy-MM-dd').format(params.start),
          'end_date': DateFormat('yyyy-MM-dd').format(params.end),
        },
        options: Options(headers: header),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = VisitModel.fromJson(response.data);
      return Right(data);
    } on DioException catch (e) {
      final message = e.response?.data is Map
          ? e.response?.data['message']
          : e.message;
      return Left(ServerFailure(message ?? 'Unknown Error', 400));
    } on FormatException catch (e) {
      return Left(ServerFailure(e.message, 500));
    } catch (e) {
      return Left(ServerFailure(e.toString(), 500));
    }
  }
}
