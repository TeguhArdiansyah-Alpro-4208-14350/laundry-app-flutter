import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'auth/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://lughcetjzasqukfejpeu.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imx1Z2hjZXRqemFzcXVrZmVqcGV1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njc5NjA0MTUsImV4cCI6MjA4MzUzNjQxNX0._ZA2QKUQaG4jVOeDqq0IN2f-7bIqlEeMXrSFW_6qPoQ',
  );

  runApp(LaundryKuApp());
}

class LaundryKuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Laundry Ku',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoginPage(),
    );
  }
}
