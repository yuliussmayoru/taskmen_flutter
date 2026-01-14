import 'package:equatable/equatable.dart';

class CommonEntity extends Equatable {
  final String status;
  final String message;

  const CommonEntity({required this.status, required this.message});

  @override
  List<Object?> get props => [status, message];
}
