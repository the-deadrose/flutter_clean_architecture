import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/usecase.dart';
import '../entities/sample_entity.dart';
import '../repositories/sample_repository.dart';

class GetSampleDetail extends UseCase<SampleEntity, String> {
  final SampleRepository repository;

  GetSampleDetail(this.repository);

  @override
  Future<Either<Failure, SampleEntity>> call(String params) async {
    return repository.getSampleDetail(params);
  }
}