import 'package:bloc_tutorial/bloc/counter/counter_bloc.dart';
import 'package:bloc_tutorial/bloc/counter/counter_event.dart';
import 'package:bloc_tutorial/bloc/counter/counter_state.dart';
import 'package:bloc_tutorial/ui/posts/posts_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterBloc(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: const Text("Counter Example")),
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => PostsScreen()),
                    );
                  },
                  child: const Text('Next'),
                ),

                BlocBuilder<CounterBloc, CounterState>(
                  buildWhen: (previous, current) {
                    return previous.counter != current.counter;
                  },
                  builder: (context, state) {
                    print('Counter Text Build');

                    return Text(
                      state.counter.toString(),
                      style: const TextStyle(fontSize: 40),
                    );
                  },
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        print("hello add");
                        context.read<CounterBloc>().add(IncrementCounter());
                      },
                      child: const Text("Add"),
                    ),

                    const SizedBox(width: 20),

                    ElevatedButton(
                      onPressed: () {
                        context.read<CounterBloc>().add(DecrementCounter());
                      },
                      child: const Text("Subtract"),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
