import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/attendance/domain/entities/attendance_entity.dart';

import '../../../../core/platform/network_info.dart';
import '../repositories/attendance_repository.dart';

final class CheckAttendanceUseCase extends UseCase<AttendanceEntity, IdParams> {
  final AttendanceRepository repo;
  final NetworkInfo networkInfo;

  CheckAttendanceUseCase({required this.repo, required this.networkInfo});
  @override
  Future<Either<Failure, AttendanceEntity>?> call(IdParams params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.checkAttendance(params: params);
  }
}
