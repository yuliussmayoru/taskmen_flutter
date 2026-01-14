import 'package:dartz/dartz.dart';
import 'package:taskmen/features/attendance/domain/entities/range_entity.dart';
import 'package:taskmen/features/location/data/entities/location.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/platform/network_info.dart';
import '../../../../core/utils/use_case.dart';
import '../repositories/attendance_repository.dart';

class CheckRangeUseCase extends UseCase<RangeEntity, Location> {
  final AttendanceRepository repo;
  final NetworkInfo networkInfo;

  CheckRangeUseCase({required this.repo, required this.networkInfo});

  @override
  Future<Either<Failure, RangeEntity>?> call(Location params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.checkRange(params: params);
  }
}
