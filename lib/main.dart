import 'package:flutter/material.dart';

void main() => runApp(const ContactApp());

class ContactApp extends StatelessWidget {
  const ContactApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contacts',
      home: ContactListScreen(),
    );
  }
}

class Contact {
  final String name;
  final String phone;
  final String email;
  final String image;

  Contact(this.name, this.phone, this.email, this.image);
}

class ContactListScreen extends StatelessWidget {
  final List<Contact> contacts = [
    Contact("John Doe", "08012345678", "john@example.com", "https://i.pravatar.cc/150?img=1"),
    Contact("Mary Jane", "08123456789", "mary@example.com", "https://i.pravatar.cc/150?img=2"),
    Contact("Alex Smith", "07098765432", "alex@example.com", "https://i.pravatar.cc/150?img=3"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contacts")),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(contacts[index].image),
              ),
              title: Text(contacts[index].name),
              subtitle: Text(contacts[index].phone),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ContactDetailScreen(contact: contacts[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class ContactDetailScreen extends StatelessWidget {
  final Contact contact;
  const ContactDetailScreen({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(contact.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(contact.image),
            ),
            const SizedBox(height: 20),
            Text(contact.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Phone: ${contact.phone}", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 5),
            Text("Email: ${contact.email}", style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
