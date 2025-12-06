import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfomance/bloc/counter_bloc.dart';

class BlocTextScreen extends StatefulWidget {
  const BlocTextScreen({super.key});

  @override
  State<BlocTextScreen> createState() => _BlocTextScreenState();
}

class _BlocTextScreenState extends State<BlocTextScreen> {
  @override
  Widget build(BuildContext context) {
    log('BETWEEN CONTEXT AND SCAFFOLD ');
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 100),
          BlocBuilder<CounterBloc, CounterState>(
            builder: (context, state) {
               return Text(
                  'Count : ${state.count}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                );
              }
         ),

          Padding(
            padding: const EdgeInsets.only(top: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton(
                  onPressed: () {
                    context.read<CounterBloc>().add(CounterEvent.increment());
                  },
                  child: Icon(Icons.add, size: 40, color: Colors.blue),
                ),
                TextButton(
                  onPressed: () {
                    context.read<CounterBloc>().add(CounterEvent.decrement());
                  },
                  child: Icon(Icons.remove, size: 40, color: Colors.blue),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 3,
              itemBuilder: (context, index) {
                log('INSIDE LISTVIEW BUILDER');
                return Text('Testing rebuilds.....');
              },
            ),
          ),
        ],
      ),
    );
  }
}
