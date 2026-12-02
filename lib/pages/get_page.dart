import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GetPage extends StatefulWidget {
  const GetPage({super.key});

  @override
  State<GetPage> createState() => _GetPageState();
}

class _GetPageState extends State<GetPage> {
  String hasil = 'Tekan tombol untuk mengambil data';
  bool sedangMemuat = false;

  Future<void> getData() async {
    setState(() {
      sedangMemuat = true;
      hasil = 'Memuat...';
    });

    try {
      final response = await http.get(
        Uri.parse('https://reqres.in/api/users'),
        headers: {'x-api-key': 'reqres_52352225e778476ab507c0d9f30d4214'},
      );

      if (response.statusCode != 200) {
        throw Exception('Status ${response.statusCode}: ${response.body}');
      }

      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final data = json['data'] as Map<String, dynamic>;
      final nama = '${data['first_name']} ${data['last_name']}';
      final email = data['email'] as String;

      debugPrint('Nama: $nama');
      debugPrint('Email: $email');

      setState(() {
        hasil = 'Nama: $nama\nEmail: $email';
      });
    } catch (e) {
      debugPrint('Gagal mengambil data: $e');
      setState(() {
        hasil = 'Gagal mengambil data: $e';
      });
    } finally {
      setState(() {
        sedangMemuat = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Get Page')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Get Data Page'),
            const SizedBox(height: 12),
            Text(hasil, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: sedangMemuat ? null : getData,
              child: Text(sedangMemuat ? 'Memuat...' : 'Get Data'),
            ),
          ],
        ),
      ),
    );
  }
}