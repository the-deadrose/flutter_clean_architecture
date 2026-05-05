import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class BaseBloc<E, S> extends Bloc<E, S> {
  BaseBloc(super.initialState);

  @protected
  Future<void> safeEmit<StateT>(Emitter<StateT> emit, StateT state) async {
    if (!isClosed) {
      emit(state);
    }
  }
}