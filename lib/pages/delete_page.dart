import 'package:flutter/material.dart';

class DeletePage extends StatelessWidget {
  final String itemId;

  DeletePage({required this.itemId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Delete Item'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Logic to delete the item using the itemId
            // For example, you can call a function to delete the item from your database
            deleteItem(itemId);
            Navigator.pop(context); // Go back after deletion
          },
          child: Text('Delete Item'),
        ),
      ),
    );
  }

  void deleteItem(String id) {
    // Implement your deletion logic here
    print('Item with ID $id deleted');
  }
}