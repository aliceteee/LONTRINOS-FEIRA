
import 'package:flutter/material.dart';

import 'ui/style/theme.dart';
import 'screens/login.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LontrinosApp());
}

class LontrinosApp extends StatelessWidget {
  const LontrinosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lontrinos - Clube do Livro',
      debugShowCheckedModeBanner: false,

      // Tema visual do Lontrinos
      theme: AppTheme.light,

      // Primeira tela do aplicativo
      home: const LoginScreen(),
    );
  }
}
