import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/features/login/data/models/common_data_model.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';
import 'package:taskmen/features/planning/domain/entity/planning_entity.dart';
import 'package:taskmen/features/planning/domain/repositories/planning_repository.dart';
import 'package:taskmen/features/planning/domain/usecase/create_planning_usecase.dart';
import 'package:taskmen/features/planning/domain/usecase/get_plannings_usecase.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../core/utils/env_config.dart';
import '../models/planning_model.dart';

final class PlanningRepositoryImpl implements PlanningRepository {
  final dio = sl<Dio>();
  final prefs = sl<SharedPreferences>();

  @override
  Future<Either<Failure, CommonEntity>> createPlanning({
    required PlanningParams params,
  }) async {
    const endpoint = '/planning/create';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        data: {
          'name': params.name,
          'assign_to': params.assignToId,
          'period_from': DateFormat(
            'yyyy-MM-dd',
          ).format(params.datePeriod.start),
          'period_to': DateFormat('yyyy-MM-dd').format(params.datePeriod.end),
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
  Future<Either<Failure, AllPlanningEntity>> getPlannings({
    required SearchParams params,
  }) async {
    const endpoint = '/planning/read';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        options: Options(headers: header),
        queryParameters: {
          'search': params.name,
          'supervisor': prefs.get(roleTypePrefsKey) == 'supervisor' ? 1 : 0,
        },
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = AllPlanningModel.fromJson(response.data);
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
