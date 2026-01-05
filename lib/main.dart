import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_example/pages/main_screen.dart';
import 'package:provider_example/providers/academic_provider.dart';
import 'package:provider_example/providers/profile_provider.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(
          create: (_) => ProfileProvider(),
      ),
      ChangeNotifierProvider(
          create: (_) => AcademicProvider()
      )
    ],
      child: const MyApp()
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.blue),
      ),
      home: MainScreen(),
    );
  }
}
