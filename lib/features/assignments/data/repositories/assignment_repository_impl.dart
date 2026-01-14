import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/assignments/data/models/assignment_model.dart';
import 'package:taskmen/features/assignments/data/models/type_assignment_model.dart';
import 'package:taskmen/features/assignments/domain/entities/assignment_entity.dart';
import 'package:taskmen/features/assignments/domain/entities/type_assignment_entity.dart';
import 'package:taskmen/features/assignments/domain/repositories/assignment_repository.dart';
import 'package:taskmen/features/assignments/domain/usecase/create_assignment_usecase.dart';
import 'package:taskmen/features/assignments/domain/usecase/get_dashboard_assignments_usecase.dart';
import 'package:taskmen/features/login/data/models/common_data_model.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../core/utils/env_config.dart';

final class AssignmentRepositoryImpl implements AssignmentRepository {
  final dio = sl<Dio>();
  final prefs = sl<SharedPreferences>();

  @override
  Future<Either<Failure, CommonEntity>> createAssignment({
    required AssignmentParams params,
  }) async {
    const endpoint = '/assignment/create';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        data: {
          'customer_id': params.customerId,
          'assign_to': params.salesId,
          'product_id': params.productId,
          'task': params.taskName,
          'description': params.description,
          'expected_start_date': DateFormat(
            'yyyy-MM-dd',
          ).format(params.expectedStartDate),
          'status': params.status,
          'type': params.type,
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
  Future<Either<Failure, AssignmentEntity>> getAssignmentById({
    required IdParams params,
  }) async {
    final endpoint = '/assignment/read/${params.id}';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        options: Options(headers: header),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = AssignmentModel.fromJson(response.data);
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
  Future<Either<Failure, AllAssignmentsEntity>> getAssignments({
    required IdParams params,
  }) async {
    const endpoint = '/assignment/read';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        data: {'planning_id': params.id},
        options: Options(headers: header),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = AllAssignmentsModel.fromJson(response.data);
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
  Future<Either<Failure, TypeAssignmentEntity>> getTypeAssignment() async {
    const endpoint = '/type-assignments';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        options: Options(headers: header),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = TypeAssignmentModel.fromJson(response.data);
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
  Future<Either<Failure, CommonEntity>> updateAssignment({
    required AssignmentParams params,
  }) async {
    final endpoint = '/assignment/update/${params.id}';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        data: {
          'customer_id': params.customerId,
          'assign_to': params.salesId,
          'product_id': params.productId,
          'task': params.taskName,
          'description': params.description,
          'expected_start_date': DateFormat(
            'yyyy-MM-dd',
          ).format(params.expectedStartDate),
          'status': params.status,
          'type': params.type,
          'form': params.form ?? 'update-assignment',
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
  Future<Either<Failure, AllAssignmentsEntity>> getDashboardAssignments({
    required FilterParams params,
  }) async {
    const endpoint = '/dashboard-list-total-assignment';
    final header = {'Authorization': 'Bearer ${prefs.get(tokenPrefsKey)}'};
    try {
      final response = await dio.post(
        endpoint,
        data: {
          'assign_to': params.id,
          'start_date': DateFormat(
            'yyyy-MM-dd',
          ).format(params.dateRange!.start),
          'end_date': DateFormat('yyyy-MM-dd').format(params.dateRange!.start),
        },
        options: Options(headers: header),
      );
      if (response.data is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format', 500));
      }
      final data = AllAssignmentsModel.fromJson(response.data);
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
