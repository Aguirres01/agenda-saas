import 'package:flutter/material.dart';

void main() {
  runApp(const AgendaSaasApp());
}

class AgendaSaasApp extends StatelessWidget {
  const AgendaSaasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agenda SaaS',
      home: Scaffold(
        appBar: AppBar(title: const Text('Minha Agenda')),
        body: const Center(child: Text('AgendaSaaS Mobile')),
      ),
    );
  }
}
