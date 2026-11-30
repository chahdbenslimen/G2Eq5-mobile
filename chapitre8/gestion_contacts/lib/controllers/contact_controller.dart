
import '../models/contact.dart';

class ContactController {
  List<Contact> contacts = [
    Contact('Mohamed Touns', '55007788'),
    Contact('Ahmed Ali', '22113344'),
    Contact('Sara Ben Ali', '99112233'),
  ];

  List<Contact> getContacts() {
    return contacts;
  }

  void addContact(Contact contact) {
    contacts.add(contact);
  }
}
