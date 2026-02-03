import 'package:flutter/material.dart';
import 'chat_screen.dart';

class ContactListScreen extends StatefulWidget {
  @override
  _ContactListScreenState createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {
  final List<Map<String, String>> contacts = [
    {
      'name': 'Anton',
      'photo': 'https://randomuser.me/api/portraits/men/32.jpg',
    },
    {
      'name': 'Kaia',
      'photo': 'https://randomuser.me/api/portraits/women/44.jpg',
    },
    {
      'name': 'Stybert',
      'photo': 'https://randomuser.me/api/portraits/men/65.jpg',
    },
    {
      'name': 'Diana',
      'photo': 'https://randomuser.me/api/portraits/women/68.jpg',
    },
    {
      'name': 'Eve',
      'photo': 'https://randomuser.me/api/portraits/women/12.jpg',
    },
  ];

  Map<String, int> unreadCount = {
    'Anton': 2,
    'Kaia': 0,
    'Stybert': 1,
    'Diana': 0,
    'Eve': 3,
  };

  // Dummy story
  final List<Map<String, String>> stories = [
    {
      'name': 'Anton',
      'photo': 'https://randomuser.me/api/portraits/men/32.jpg',
      'story': 'Anton sedang liburan!'
    },
    {
      'name': 'Kaia',
      'photo': 'https://randomuser.me/api/portraits/women/44.jpg',
      'story': 'Kaia upload foto baru.'
    },
    {
      'name': 'Diana',
      'photo': 'https://randomuser.me/api/portraits/women/68.jpg',
      'story': 'Diana di cafe.'
    },
  ];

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
        child: Column(
          children: [
            // Story preview dummy
            Container(
              height: 90,
              padding: EdgeInsets.symmetric(vertical: 8),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: stories.length,
                separatorBuilder: (_, __) => SizedBox(width: 12),
                itemBuilder: (context, idx) {
                  final story = stories[idx];
                  return GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => Dialog(
                          backgroundColor: Colors.black87,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          child: Container(
                            padding: EdgeInsets.all(16),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ClipOval(
                                  child: Image.network(
                                    story['photo']!,
                                    width: 80,
                                    height: 80,
                                    fit: BoxFit.cover,
                                    errorBuilder: (ctx, err, stack) => Icon(Icons.person, size: 80, color: Colors.white30),
                                  ),
                                ),
                                SizedBox(height: 12),
                                Text(story['name']!, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                                SizedBox(height: 8),
                                Text(story['story']!, style: TextStyle(color: Colors.white70, fontSize: 15)),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.purpleAccent, width: 3),
                          ),
                          child: ClipOval(
                            child: Image.network(
                              story['photo']!,
                              fit: BoxFit.cover,
                              errorBuilder: (ctx, err, stack) => Icon(Icons.person, size: 40, color: Colors.white30),
                            ),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(story['name']!, style: TextStyle(color: Colors.white, fontSize: 13)),
                      ],
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  final contact = contacts[index];
                  final name = contact['name']!;
                  final photo = contact['photo']!;
                  // Ambil preview chat terakhir
                  String preview = '';
                  final chatList = ChatScreenState.chatMessages[name];
                  if (chatList != null && chatList.isNotEmpty) {
                    preview = chatList.last['text'] ?? '';
                  } else {
                    preview = 'Belum ada pesan';
                  }
                  return Card(
                    color: Colors.white.withOpacity(0.08),
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.transparent,
                        child: ClipOval(
                          child: Image.network(
                            photo,
                            fit: BoxFit.cover,
                            errorBuilder: (ctx, err, stack) => Icon(Icons.person, color: Colors.white30),
                          ),
                        ),
                      ),
                      title: Text(name, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                      subtitle: Text(preview, style: TextStyle(color: Colors.white70, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                      trailing: unreadCount[name]! > 0
                          ? Container(
                              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.redAccent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                unreadCount[name].toString(),
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            )
                          : null,
                      onTap: () => openChat(name),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
