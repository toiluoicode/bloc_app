import 'package:flutter/animation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<int>{
  CounterCubit(super.initialState);

  void inCrement() => emit(state + 1);

  void deCrement() => emit (state - 1 );
  @override
  void onChange(Change<int> change) {
    // TODO: implement onChange
    super.onChange(change);
    print(change);
  }
}