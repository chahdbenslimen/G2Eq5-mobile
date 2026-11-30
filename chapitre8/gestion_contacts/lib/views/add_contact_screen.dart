
import 'package:flutter/material.dart';

import '../models/contact.dart';

class AddContactScreen extends StatefulWidget {

  @override
  State<AddContactScreen> createState() =>
      _AddContactScreenState();
}

class _AddContactScreenState
    extends State<AddContactScreen> {

  final TextEditingController nomController =
      TextEditingController();

  final TextEditingController telephoneController =
      TextEditingController();

  void enregistrerContact() {

    String nom = nomController.text.trim();

    String telephone =
        telephoneController.text.trim();

    if (nom.isEmpty || telephone.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Veuillez remplir tous les champs'),
        ),
      );

      return;
    }

    Contact nouveauContact =
        Contact(nom, telephone);

    Navigator.pop(context, nouveauContact);
  }

  @override
  void dispose() {
    nomController.dispose();
    telephoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Ajouter un contact'),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: nomController,
              decoration: InputDecoration(
                labelText: 'Nom',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: telephoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Téléphone',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: enregistrerContact,
              child: Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}
