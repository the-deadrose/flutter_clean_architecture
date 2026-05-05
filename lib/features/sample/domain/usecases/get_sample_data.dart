import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/usecase.dart';
import '../entities/sample_entity.dart';
import '../repositories/sample_repository.dart';

class GetSampleData extends UseCase<List<SampleEntity>, NoParams> {
  final SampleRepository repository;

  GetSampleData(this.repository);

  @override
  Future<Either<Failure, List<SampleEntity>>> call(NoParams params) async {
    return repository.getSampleData();
  }
}