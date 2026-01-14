import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/home/domain/entities/product_focus_entity.dart';
import 'package:taskmen/features/home/domain/repositories/dashboard_repository.dart';

final class GetProductFocusUseCase
    extends UseCase<ProductFocusEntity, DateTimeRange> {
  final NetworkInfo networkInfo;
  final DashboardRepository repo;

  GetProductFocusUseCase({required this.networkInfo, required this.repo});

  @override
  Future<Either<Failure, ProductFocusEntity>?> call(
      DateTimeRange params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getProductFocus(params: params);
  }
}
