import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/getpage');
              },
              child: const Text('Go to GET Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/postpage');
              },
              child: const Text('Go to POST Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/putpage');
              },
              child: const Text('Go to PUT Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/patchpage');
              },
              child: const Text('Go to PATCH Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/deletepage');
              },
              child: const Text('Go to DELETE Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/contactpage');
              },
              child: const Text('Go to Contact List Page'),
            ), 
          ],
        ),
      ),
    );     
  }
}