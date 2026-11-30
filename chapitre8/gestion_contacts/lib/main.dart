
import 'package:flutter/material.dart';

import 'views/contact_list_screen.dart';
import 'views/contact_detail_screen.dart';
import 'views/add_contact_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion des contacts',
      initialRoute: '/',
      routes: {
        '/': (context) => ContactListScreen(),
        '/detail': (context) => ContactDetailScreen(),
        '/add': (context) => AddContactScreen(),
      },
    );
  }
}
