import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int selectedTab = 0;

  final List<Map<String, dynamic>> recentNotifications = [
    {
      'title': 'Super Offer!',
      'desc': 'Get 60% off on your first booking today!',
      'time': 'Sun, 12:40 PM',
      'color': Colors.orangeAccent,
    },
    {
      'title': 'New Fitness Plan',
      'desc': 'Try our updated workout routines for free!',
      'time': 'Mon, 11:50 PM',
      'color': Colors.greenAccent,
    },
  ];

  final List<Map<String, dynamic>> earlierNotifications = [
    {
      'title': 'Limited Time Deal',
      'desc': 'Flat 50% off on all destinations this week!',
      'time': 'Tue, 10:56 PM',
      'color': Colors.blueAccent,
    },
    {
      'title': 'Special Event',
      'desc': 'Join our outdoor fitness challenge this weekend!',
      'time': 'Wed, 12:40 PM',
      'color': Colors.purpleAccent,
    },
  ];

  final List<Map<String, dynamic>> archivedNotifications = [
    {
      'title': 'App Update',
      'desc': 'Update available with improved UI and bug fixes.',
      'time': 'Fri, 11:50 PM',
      'color': Colors.redAccent,
    },
    {
      'title': 'Membership Reminder',
      'desc': 'Your premium membership expires soon.',
      'time': 'Sat, 10:56 PM',
      'color': Colors.tealAccent,
    },
  ];

  List<Map<String, dynamic>> get currentList {
    if (selectedTab == 1) return earlierNotifications;
    if (selectedTab == 2) return archivedNotifications;
    return recentNotifications;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Notifications',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all, color: Colors.blueAccent),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All marked as read')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildTab(Icons.fiber_new, 'Recent', 0),
                _buildTab(Icons.history, 'Earlier', 1),
                _buildTab(Icons.archive, 'Archived', 2),
              ],
            ),
          ),

          Expanded(
            child: currentList.isEmpty
                ? _buildEmptyState()
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemCount: currentList.length,
                    itemBuilder: (ctx, i) {
                      final n = currentList[i];
                      return Dismissible(
                        key: ValueKey(n['title']),
                        direction: DismissDirection.horizontal,
                        background: Container(
                          color: Colors.redAccent,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        secondaryBackground: Container(
                          color: Colors.blueAccent,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.archive, color: Colors.white),
                        ),
                        onDismissed: (direction) {
                          setState(() => currentList.removeAt(i));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                direction == DismissDirection.startToEnd
                                    ? 'Notification deleted'
                                    : 'Notification archived',
                              ),
                            ),
                          );
                        },
                        child: _buildNotificationCard(n),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(IconData icon, String title, int index) {
    final bool isSelected = selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.blueAccent.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Colors.blueAccent : Colors.grey),
            const SizedBox(width: 6),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.blueAccent : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationCard(Map<String, dynamic> n) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [(n['color'] as Color).withOpacity(0.6), Colors.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: (n['color'] as Color).withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(2, 3),
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: n['color'],
          child: const Icon(Icons.notifications_active, color: Colors.white),
        ),
        title: Text(
          n['title'],
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          n['desc'],
          style: const TextStyle(color: Colors.black87),
        ),
        trailing: Text(
          n['time'],
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_off_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 10),
          const Text(
            'No Notifications',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          const SizedBox(height: 5),
          const Text(
            'You’re all caught up!',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
