part of 'sample_bloc.dart';

abstract class SampleEvent extends Equatable {
  const SampleEvent();

  @override
  List<Object?> get props => [];
}

class SampleLoadRequested extends SampleEvent {
  const SampleLoadRequested();
}

class SampleRefreshRequested extends SampleEvent {
  const SampleRefreshRequested();
}