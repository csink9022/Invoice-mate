import 'package:flutter/material.dart';

import '../shared/theme/app_theme.dart';
import 'app_shell.dart';

void runInvoiceMateApp() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const InvoiceMateApp());
}

class InvoiceMateApp extends StatelessWidget {
  const InvoiceMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Invoice Mate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const AppShell(),
    );
  }
}
