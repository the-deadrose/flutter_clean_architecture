import 'package:dartz/dartz.dart';
import 'failures.dart';

typedef Result<T> = Future<Either<Failure, T>>;
typedef ResultVoid = Future<Either<Failure, void>>;
