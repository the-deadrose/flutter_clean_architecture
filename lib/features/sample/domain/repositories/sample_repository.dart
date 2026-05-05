import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/sample_entity.dart';

abstract class SampleRepository {
  Future<Either<Failure, List<SampleEntity>>> getSampleData();
  Future<Either<Failure, SampleEntity>> getSampleDetail(String id);
  Future<Either<Failure, void>> cacheSampleData(List<SampleEntity> items);
}