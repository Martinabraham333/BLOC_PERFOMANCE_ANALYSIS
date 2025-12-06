import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'counter_event.dart';
part 'counter_state.dart';
part 'counter_bloc.freezed.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState()) {
    on<Increment>((event, emit) {
      int count = state.count + 1;
      emit(state.copyWith(count: count));
    });

    on<Decrement>((event, emit) {
         int count = state.count - 1;
      emit(state.copyWith(count: count));
    });
  }
}
