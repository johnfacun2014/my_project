import 'package:flutter/material.dart';
import 'package:my_project/screens/DashBoardWrapper.dart';
import 'package:provider/provider.dart';
import '../providers/name_provider.dart';
import '../providers/program_provider.dart';

class AppProvidersWrapper extends StatelessWidget {
  const AppProvidersWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProgramProvider()),
        ChangeNotifierProvider(create: (_) => NameProvider()),
      ],
      child: const DashboardWrapper(),
    );
  }
}
