import 'package:flutter_bloc/flutter_bloc.dart';

part "counter_event.dart";
part "counter_state.dart";

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  int _count = 0;

  CounterBloc() : super(CounterState(0)) {
    on<DecrementEvent>(_dec);
    on<IncrementEvent>((CounterEvent event, Emitter emit) {
      _count++;
      emit(CounterState(_count));
    });
  }

  _dec(CounterEvent event, Emitter emit) {
    _count--;
    emit(CounterState(_count));
  }

  void _inc(CounterEvent event, Emitter emit) {
    _count++;
    emit(CounterState(_count));
  }
}
