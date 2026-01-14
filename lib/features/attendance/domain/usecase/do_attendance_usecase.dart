import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';

import '../repositories/attendance_repository.dart';

class DoAttendanceUseCase extends UseCase<CommonEntity, AttendanceParams> {
  final AttendanceRepository repo;
  final NetworkInfo networkInfo;

  DoAttendanceUseCase({required this.repo, required this.networkInfo});

  @override
  Future<Either<Failure, CommonEntity>?> call(AttendanceParams params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.doAttendance(params: params);
  }
}

class AttendanceParams {
  final double latitude;
  final double longitude;
  final String location;
  final String? type;
  final String? description;

  const AttendanceParams(
      {required this.latitude,
      required this.longitude,
      this.type,
      this.description,
      required this.location});
}
