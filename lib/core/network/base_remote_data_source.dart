import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../errors/exceptions.dart';
import '../errors/failures.dart';
import '../utils/logger.dart';

abstract class BaseRemoteDataSource {
  Future<Either<Failure, T>> safeApiCall<T>(Future<T> Function() apiCall) async {
    try {
      final result = await apiCall();
      return Right(result);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } on AppException catch (e) {
      return Left(e.toFailure());
    } catch (e) {
      logger.error('Unexpected error: $e');
      return const Left(UnknownFailure());
    }
  }

  Failure _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure(message: 'Connection timeout');
      case DioExceptionType.connectionError:
        return const NetworkFailure(message: 'No internet connection');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        final message = _extractErrorMessage(e.response);
        if (statusCode == 401) {
          return ServerFailure(message: message, code: statusCode);
        }
        return ServerFailure(message: message, code: statusCode);
      case DioExceptionType.cancel:
        return const ServerFailure(message: 'Request was cancelled');
      case DioExceptionType.badCertificate:
        return const ServerFailure(message: 'Bad certificate');
      case DioExceptionType.unknown:
        return NetworkFailure(message: e.message ?? 'Unknown network error');
    }
  }

  String _extractErrorMessage(Response? response) {
    if (response?.data is Map) {
      final data = response!.data as Map;
      return data['message']?.toString() ?? 'Server error occurred';
    }
    return 'Server error occurred';
  }
}