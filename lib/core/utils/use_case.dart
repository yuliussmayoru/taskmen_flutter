import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../error/failures.dart';

abstract class UseCase<T, Params> {
  Future<Either<Failure, T>?> call(Params params);
}

class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}

class DateParams extends Equatable {
  final DateTime dateTime;

  const DateParams({required this.dateTime});

  @override
  List<Object?> get props => [dateTime];
}

class IdParams extends Equatable {
  final dynamic id;

  const IdParams({this.id});

  @override
  List<Object?> get props => [id];
}
