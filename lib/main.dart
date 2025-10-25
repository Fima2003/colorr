import 'package:colorr/blocs/color_cubit/color_cubit.dart';
import 'package:colorr/screens/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}
/// Root widget of the application.
class MyApp extends StatelessWidget {
  /// Constructor for MyApp.
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ColorCubit()..getRandomColor(),
      child: const MaterialApp(
        title: 'Colorr',
        home: MainScreen(),
      ),
    );
  }
}
