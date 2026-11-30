
import 'package:flutter/material.dart';

import '../controllers/contact_controller.dart';
import '../models/contact.dart';

class ContactListScreen extends StatefulWidget {
  @override
  State<ContactListScreen> createState() =>
      _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {

  final ContactController controller = ContactController();

  late List<Contact> contacts;

  @override
  void initState() {
    super.initState();
    contacts = controller.getContacts();
  }

  // Navigation vers la page detail
  void ouvrirDetail(Contact contact) async {

    final resultat = await Navigator.pushNamed(
      context,
      '/detail',
      arguments: contact,
    );

    if (resultat != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(resultat.toString()),
        ),
      );
    }
  }

  // Ajouter un contact
  void ajouterContact() async {

    final resultat = await Navigator.pushNamed(
      context,
      '/add',
    );

    if (resultat != null && resultat is Contact) {

      setState(() {
        controller.addContact(resultat);
        contacts = controller.getContacts();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Contact ajouté avec succès !'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Liste des contacts'),
      ),

      body: ListView.builder(
        itemCount: contacts.length,

        itemBuilder: (context, index) {

          return ListTile(
            leading: Icon(Icons.person),

            title: Text(contacts[index].nom),

            subtitle: Text(contacts[index].telephone),

            trailing: Icon(Icons.arrow_forward_ios),

            onTap: () {
              ouvrirDetail(contacts[index]);
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: ajouterContact,
        child: Icon(Icons.add),
      ),
    );
  }
}
