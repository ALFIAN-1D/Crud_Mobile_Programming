import 'package:flutter/material.dart';

class PatchPage extends StatelessWidget {
  const PatchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Patch Page'),
      ),
      body: const Center(
        child: Text('This is the Patch Page'),
      ),
    );
  }
}