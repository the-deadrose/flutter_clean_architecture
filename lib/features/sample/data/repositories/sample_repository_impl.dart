import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/sample_entity.dart';
import '../../domain/repositories/sample_repository.dart';
import '../datasources/sample_local_data_source.dart';
import '../datasources/sample_remote_data_source.dart';
import '../models/sample_model.dart';

class SampleRepositoryImpl implements SampleRepository {
  final SampleRemoteDataSource remoteDataSource;
  final SampleLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  SampleRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<SampleEntity>>> getSampleData() async {
    if (await networkInfo.isConnected) {
      try {
        final remoteModels = await remoteDataSource.getSampleData();
        final entities = remoteModels.map((m) => m.toEntity()).toList();
        await localDataSource.cacheSampleData(remoteModels);
        return Right(entities);
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      try {
        final cachedModels = await localDataSource.getCachedSampleData();
        return Right(cachedModels.map((m) => m.toEntity()).toList());
      } catch (e) {
        return const Left(CacheFailure());
      }
    }
  }

  @override
  Future<Either<Failure, SampleEntity>> getSampleDetail(String id) async {
    if (await networkInfo.isConnected) {
      try {
        final model = await remoteDataSource.getSampleDetail(id);
        return Right(model.toEntity());
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, void>> cacheSampleData(List<SampleEntity> items) async {
    try {
      final models = items.map(SampleModel.fromEntity).toList();
      await localDataSource.cacheSampleData(models);
      return const Right(null);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }
}