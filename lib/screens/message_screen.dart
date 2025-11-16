import 'package:flutter/material.dart';
import 'chat_screen.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object>> messages = [
      {
        'name': 'Alice',
        'message': 'Hey! Your booking has been confirmed.',
        'time': '2m ago',
        'color': Colors.pinkAccent,
      },
      {
        'name': 'John',
        'message': 'Your tour guide will contact you soon.',
        'time': '15m ago',
        'color': Colors.blueAccent,
      },
      {
        'name': 'Maria',
        'message': 'Payment received successfully!',
        'time': '1h ago',
        'color': Colors.green,
      },
      {
        'name': 'David',
        'message': 'Your trip starts tomorrow at 9 AM.',
        'time': '3h ago',
        'color': Colors.orangeAccent,
      },
      {
        'name': 'Support',
        'message': 'We’re here if you need any help!',
        'time': '1d ago',
        'color': Colors.purpleAccent,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.teal,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE0F7FA), Color(0xFFFFFFFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: messages.length,
          itemBuilder: (ctx, i) {
            final msg = messages[i];
            final name = msg['name'] as String;
            final text = msg['message'] as String;
            final time = msg['time'] as String;
            final color = msg['color'] as Color;

            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              shadowColor: color.withOpacity(0.35),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                leading: Hero(
                  tag: name,
                  child: CircleAvatar(
                    radius: 26,
                    backgroundColor: color.withOpacity(0.18),
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: color,
                      child: Text(
                        name[0].toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                title: Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                subtitle: Text(text, style: TextStyle(color: Colors.grey[700])),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      time,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 4),
                    Icon(Icons.chevron_right, color: Colors.teal.shade700),
                  ],
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChatScreen(name: name, color: color),
                    ),
                  );
                },
              ),
            );
          },
          separatorBuilder: (_, __) => const SizedBox(height: 12),
        ),
      ),
    );
  }
}
