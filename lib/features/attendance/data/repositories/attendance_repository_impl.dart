import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/utils/env_config.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/attendance/data/models/range_model.dart';
import 'package:taskmen/features/attendance/domain/entities/attendance_entity.dart';
import 'package:taskmen/features/attendance/domain/entities/range_entity.dart';
import 'package:taskmen/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:taskmen/features/attendance/domain/usecase/do_attendance_usecase.dart';
import 'package:taskmen/features/location/data/entities/location.dart';
import 'package:taskmen/features/login/data/models/common_data_model.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';
import 'package:taskmen/injection_container.dart';

import '../models/attendance_model.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  final dio = sl<Dio>();
  final prefs = sl<SharedPreferences>();

  @override
  Future<Either<Failure, CommonEntity>> doAttendance({
    required AttendanceParams params,
  }) async {
    final endpoint = params.type == 'in' ? '/clock-in' : '/clock-out';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        data: params.type == 'in'
            ? {
                'lat': params.latitude,
                'lng': params.longitude,
                'location': params.location,
                'description': params.description,
                'check_in': DateFormat(
                  'yyyy-MM-dd HH:mm:ss',
                ).format(DateTime.now()),
              }
            : {
                'lat': params.latitude,
                'lng': params.longitude,
                'location': params.location,
                'description': params.description,
                'check_out': DateFormat(
                  'yyyy-MM-dd HH:mm:ss',
                ).format(DateTime.now()),
              },
        options: Options(headers: header),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = CommonDataModel.fromJson(response.data);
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
  Future<Either<Failure, RangeEntity>> checkRange({
    required Location params,
  }) async {
    const endpoint = '/check-location';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        data: {'lat': params.latitude, 'lng': params.longitude},
        options: Options(headers: header),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = RangeModel.fromJson(response.data);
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
  Future<Either<Failure, AttendanceEntity>> checkAttendance({
    required IdParams params,
  }) async {
    const endpoint = '/check-attendance';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        data: params.id == 'in'
            ? {
                'check_in': DateFormat(
                  'yyyy-MM-dd HH:mm:ss',
                ).format(DateTime.now()),
              }
            : {
                'check_out': DateFormat(
                  'yyyy-MM-dd HH:mm:ss',
                ).format(DateTime.now()),
              },
        queryParameters: params.id == 'in'
            ? {'check': 'clock-in'}
            : {'check': 'clock-out'},
        options: Options(headers: header),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = AttendanceModel.fromJson(response.data);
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
