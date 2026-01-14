import 'model/error.dart';

class ServerException implements Exception {
  ServerException({required this.error});
  final ErrorModel error;
}

class CacheException implements Exception {
  CacheException({required this.message});
  final String message;
}
