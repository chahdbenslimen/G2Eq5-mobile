
import 'package:flutter/material.dart';

import '../models/contact.dart';

class ContactDetailScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    final args =
        ModalRoute.of(context)?.settings.arguments;

    // Gestion des erreurs
    if (args is! Contact) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Erreur'),
        ),

        body: Center(
          child: Text('Aucun contact reçu !'),
        ),
      );
    }

    final Contact contact = args;

    return Scaffold(
      appBar: AppBar(
        title: Text('Détail du contact'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Icon(
              Icons.account_circle,
              size: 100,
              color: Colors.blue,
            ),

            SizedBox(height: 20),

            Text(
              'Nom : ${contact.nom}',
              style: TextStyle(fontSize: 20),
            ),

            SizedBox(height: 10),

            Text(
              'Téléphone : ${contact.telephone}',
              style: TextStyle(fontSize: 20),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  'Contact ${contact.nom} confirmé !',
                );
              },

              child: Text('Confirmer'),
            ),
          ],
        ),
      ),
    );
  }
}
