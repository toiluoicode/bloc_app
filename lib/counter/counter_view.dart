import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_app/counter/counter_cubit.dart';

class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CounterCubit, int>(
        builder: (context, state) {
          return Center(
            child: Text(state.toString(), style: TextStyle(fontSize: 50)),
          );
        },
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // increment
          FloatingActionButton(
              onPressed: () => context.read<CounterCubit>().inCrement(),
              child: Icon(Icons.add)
          ),
          SizedBox(height: 25,),
          // Decrement
          FloatingActionButton(
              onPressed: () => context.read<CounterCubit>().deCrement(),
              child: Icon(Icons.remove),
          )
        ],
      ),
    );
  }
}
