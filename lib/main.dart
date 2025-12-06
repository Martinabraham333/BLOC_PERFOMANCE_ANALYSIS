import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfomance/bloc/counter_bloc.dart';
import 'package:perfomance/bloc_scaffold_screen.dart';
import 'package:perfomance/bloc_text_screen.dart';
import 'package:perfomance/setstate_screen.dart';

void main() {
  runApp(BlocProvider(create: (context) => CounterBloc(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: SetstateScreen(),
      // home: BlocScaffoldScreen(),
      home: BlocTextScreen(),
    );
  }
}
