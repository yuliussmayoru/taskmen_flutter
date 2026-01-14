import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/features/create_planning/data/models/sales_model.dart';

import 'package:taskmen/features/create_planning/domain/entity/sales_entity.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../core/utils/env_config.dart';
import '../../domain/repositories/sales_repository.dart';

final class SalesRepositoryImpl implements SalesRepository {
  final dio = sl<Dio>();
  final prefs = sl<SharedPreferences>();

  @override
  Future<Either<Failure, SalesEntity>> getSales() async {
    const endpoint = '/employees';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        options: Options(headers: header),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = SalesModel.fromJson(response.data);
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
