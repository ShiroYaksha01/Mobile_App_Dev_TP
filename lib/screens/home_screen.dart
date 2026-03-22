import 'package:flutter/material.dart';
import 'package:week2_profile/widgets/student_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Profile',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 241, 22, 6)),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Student Profile'),
        ),
        body: Align(
          alignment: Alignment.bottomCenter,
          child: StudentCard(
            name: 'Tek Chansetha',
            major: 'Computer Science',
            year: 4,
          ),
        ),
      )
    );
  }
}


