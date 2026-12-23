import 'package:flutter/material.dart';
import 'package:mykpdrm/app/widgets/navigationbar.widget.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const AppNavigationBar(),
      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}