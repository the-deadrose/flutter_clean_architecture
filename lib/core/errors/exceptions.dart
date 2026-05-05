import 'failures.dart';

class AppException implements Exception {
  final String message;
  final int? statusCode;
  final String? identifier;

  const AppException({
    required this.message,
    this.statusCode,
    this.identifier,
  });

  Failure toFailure() {
    if (statusCode != null && statusCode! >= 500) {
      return ServerFailure(message: message, code: statusCode);
    }
    if (statusCode != null && statusCode! == 0) {
      return NetworkFailure(message: message, code: statusCode);
    }
    return ServerFailure(message: message, code: statusCode);
  }
}

class ServerException extends AppException {
  const ServerException({super.message = 'Server error', super.statusCode, super.identifier});
}

class NetworkException extends AppException {
  const NetworkException({super.message = 'No internet connection', super.statusCode = 0, super.identifier});
}

class CacheException extends AppException {
  const CacheException({super.message = 'Cache error', super.statusCode, super.identifier});
}

class AuthException extends AppException {
  const AuthException({super.message = 'Authentication error', super.statusCode = 401, super.identifier});
}
