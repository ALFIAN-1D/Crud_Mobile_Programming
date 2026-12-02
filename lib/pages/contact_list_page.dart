import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/contact_model.dart';

class ContactListPage extends StatelessWidget {
  Future<List<Contact>> getAll() async {
    var response = await http.get(
      Uri.parse('https://reqres.in/api/users'),
      headers: {
        'x-api-key': 'reqres_8b936fbfd1ed4c4fa773c60aa41fa982',
      },
    );
    var data = jsonDecode(response.body);
    return (data['data'] as List)
        .map((json) => Contact.fromJson(json))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact List Page'),
      ),
      body: FutureBuilder<List<Contact>>(
        future: getAll(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            var contacts = snapshot.data ?? [];
            return ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                var contact = contacts[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(contact.avatar),
                  ),
                  title: Text('${contact.firstName} ${contact.lastName}'),
                  subtitle: Text(contact.email),
                );
              },
            );
          }
        },
      ),
    );
  }
}