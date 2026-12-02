import 'package:crud_flutter/pages/contact_list_page.dart';
import 'package:crud_flutter/pages/delete_page.dart';
import 'package:crud_flutter/pages/get_page.dart';
import 'package:crud_flutter/pages/home_page.dart';
import 'package:crud_flutter/pages/patch_page.dart';
import 'package:crud_flutter/pages/post_page.dart';
import 'package:crud_flutter/pages/put_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); 

@override
Widget build(BuildContext context) {
  return MaterialApp(
    routes: {
      '/HomePage': (context) => HomePage(),
      '/getpage': (context) => GetPage(),
      '/postpage': (context) => PostPage(),
      '/putpage': (context) => PutPage(),
      '/patchpage': (context) => PatchPage(),
      '/deletepage': (context) => DeletePage(itemId: '',),
      '/contactpage': (context) => ContactListPage(),
      },
      initialRoute: '/HomePage',
    );
  }
}