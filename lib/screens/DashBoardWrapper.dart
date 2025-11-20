import 'package:flutter/material.dart';
import 'package:my_project/screens/program_list_screen.dart';

class DashboardWrapper extends StatelessWidget {
  const DashboardWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ProgramListScreen()
    );
  }
}
