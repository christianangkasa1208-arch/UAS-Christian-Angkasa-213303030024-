import 'package:flutter/material.dart';
import 'chat_screen.dart';

class ContactListScreen extends StatefulWidget {
  @override
  _ContactListScreenState createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {
  final List<String> contacts = [
    'Anton',
    'Kaia',
    'Stybert',
    'Diana',
    'Eve',
  ];

  // Simpan jumlah pesan baru (dummy)
  Map<String, int> unreadCount = {
    'Anton': 2,
    'Kaia': 0,
    'Stybert': 1,
    'Diana': 0,
    'Eve': 3,
  };

  void openChat(String contact) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreen(contactName: contact),
      ),
    );
    setState(() {
      unreadCount[contact] = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contacts', style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4F5BD5), Color(0xFF962FBF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          itemCount: contacts.length,
          itemBuilder: (context, index) {
            final contact = contacts[index];
            return Card(
              color: Colors.white.withOpacity(0.08),
              margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.deepPurpleAccent,
                  child: Text(contact[0], style: TextStyle(color: Colors.white)),
                ),
                title: Text(contact, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                trailing: unreadCount[contact]! > 0
                    ? Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          unreadCount[contact].toString(),
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      )
                    : null,
                onTap: () => openChat(contact),
              ),
            );
          },
        ),
      ),
    );
  }
}
