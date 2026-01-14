import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/utils/use_case.dart';

import 'package:taskmen/features/checkin_visit/data/models/visit_model.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/repositories/visit_repository.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/check_in_usecase.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/create_visit_usecase.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/get_checkin_range_usecase.dart';
import 'package:taskmen/features/location/data/entities/location.dart';
import 'package:taskmen/features/login/data/models/common_data_model.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';

import '../../../../core/utils/env_config.dart';
import '../../../../injection_container.dart';

final class VisitRepositoryImpl implements VisitRepository {
  final dio = sl<Dio>();
  final prefs = sl<SharedPreferences>();

  @override
  Future<Either<Failure, VisitEntity>> getVisits({
    required DateTimeRange params,
  }) async {
    const endpoint = '/visit/read';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        options: Options(headers: header),
        data: {
          'start_date': DateFormat('yyyy-MM-dd').format(params.start),
          'end_date': DateFormat('yyyy-MM-dd').format(params.end),
          "from_read": "planning",
        },
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = VisitModel.fromJson(response.data);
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
  Future<Either<Failure, VisitByIdEntity>> getVisitById({
    required IdParams params,
  }) async {
    final endpoint = '/visit/read/${params.id}';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        options: Options(headers: header),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = VisitByIdModel.fromJson(response.data);
      return Right(data);
    } on FormatException catch (e) {
      return Left(ServerFailure(e.toString(), 500));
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
  Future<Either<Failure, CommonEntity>> createVisit({
    required CreateVisitParams params,
  }) async {
    final endpoint = '/visit/update/${params.id}';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        options: Options(headers: header),
        data: {'check_supervisor': params.checkSupervisor},
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = CommonDataModel.fromJson(response.data);
      return Right(data);
    } on FormatException catch (e) {
      return Left(ServerFailure(e.toString(), 500));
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
  Future<Either<Failure, CheckVisitEntity>> checkVisit({
    required Location params,
  }) async {
    const endpoint = '/visit/check';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        options: Options(headers: header),
        data: {'lat': params.latitude, 'lng': params.longitude},
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = CheckVisitModel.fromJson(response.data);
      return Right(data);
    } on FormatException catch (e) {
      return Left(ServerFailure(e.toString(), 500));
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
  Future<Either<Failure, VisitByIdEntity>> doVisit({
    required VisitParams params,
  }) async {
    final endpoint = params.type == 'out'
        ? '/visit/check-out'
        : '/visit/check-in';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};

    final body = params.type == 'out'
        ? {
            'id': params.id,
            'out_lat': params.lat,
            'out_lng': params.lon,
            'out_location': params.location,
            'date_out': DateFormat(
              'yyyy-MM-dd HH:mm:ss',
            ).format(DateTime.now()),
          }
        : {
            'id': params.id,
            'in_lat': params.lat,
            'in_lng': params.lon,
            'in_location': params.location,
            'date_in': DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now()),
          };

    try {
      final response = await dio.post(
        endpoint,
        options: Options(headers: header),
        data: body,
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = VisitByIdModel.fromJson(response.data);
      return Right(data);
    } on FormatException catch (e) {
      return Left(ServerFailure(e.toString(), 500));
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
  Future<Either<Failure, CheckVisitEntity>> getCheckInRange({
    required CheckInRangeParams params,
  }) async {
    const endpoint = '/visit/check-check-in';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        options: Options(headers: header),
        data: {'lat': params.lat, 'lng': params.lon, 'id': params.id},
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = CheckVisitModel.fromJson(response.data);
      return Right(data);
    } on FormatException catch (e) {
      return Left(ServerFailure(e.toString(), 500));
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
