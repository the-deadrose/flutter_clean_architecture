import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/sample_entity.dart';
import '../../../../core/utils/usecase.dart';
import '../../domain/usecases/get_sample_data.dart';

part 'sample_event.dart';
part 'sample_state.dart';

class SampleBloc extends Bloc<SampleEvent, SampleState> {
  final GetSampleData getSampleData;

  SampleBloc({required this.getSampleData}) : super(const SampleInitial()) {
    on<SampleLoadRequested>(_onLoadRequested);
    on<SampleRefreshRequested>(_onRefreshRequested);
  }

  Future<void> _onLoadRequested(SampleLoadRequested event, Emitter<SampleState> emit) async {
    emit(const SampleLoading());
    final result = await getSampleData(const NoParams());
    result.fold(
      (failure) => emit(SampleError(message: failure.message)),
      (items) => emit(SampleLoaded(items: items)),
    );
  }

  Future<void> _onRefreshRequested(SampleRefreshRequested event, Emitter<SampleState> emit) async {
    final result = await getSampleData(const NoParams());
    result.fold(
      (failure) => emit(SampleError(message: failure.message)),
      (items) => emit(SampleLoaded(items: items)),
    );
  }
}