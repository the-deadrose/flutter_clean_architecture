part of 'sample_bloc.dart';

abstract class SampleState extends Equatable {
  const SampleState();

  @override
  List<Object?> get props => [];
}

class SampleInitial extends SampleState {
  const SampleInitial();
}

class SampleLoading extends SampleState {
  const SampleLoading();
}

class SampleLoaded extends SampleState {
  final List<SampleEntity> items;

  const SampleLoaded({required this.items});

  @override
  List<Object?> get props => [items];
}

class SampleError extends SampleState {
  final String message;

  const SampleError({required this.message});

  @override
  List<Object?> get props => [message];
}