import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:midterm_app_sami/screens/message_screen.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/destination_card.dart';
import '../data/sample_data.dart';
import '../models/destination.dart';
import 'detail_screen.dart';
import 'calendar_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';
import 'forgot_password_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;
  String userName = 'Sami Khan';
  String? userImage;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('name') ?? 'Sami Khan';
      userImage = prefs.getString('profileImage');
    });
  }

  void _onNav(int idx) {
    if (idx == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const SearchScreen()),
      );
      return;
    }

    final mappedIndex = idx > 2 ? idx - 1 : idx;
    setState(() => _tabIndex = mappedIndex);
  }

  Future<void> _openProfile() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ProfileScreen()),
    );
    _loadUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      _buildHomeTab(context),
      const CalendarScreen(),
      const MessageScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: tabs[_tabIndex]),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _tabIndex >= 2 ? _tabIndex + 1 : _tabIndex,
        onTap: _onNav,
      ),
      floatingActionButton: _tabIndex == 0
          ? FloatingActionButton(
              backgroundColor: Colors.deepOrangeAccent,
              child: const Icon(Icons.key),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ForgotPasswordScreen(),
                  ),
                );
              },
            )
          : null,
    );
  }

  Widget _buildHomeTab(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      padding: EdgeInsets.all(w * 0.04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: _openProfile,
                child: CircleAvatar(
                  radius: 28,
                  backgroundImage: userImage != null
                      ? (userImage!.startsWith('http')
                            ? NetworkImage(userImage!)
                            : FileImage(File(userImage!)) as ImageProvider)
                      : const NetworkImage(
                          'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
                        ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi, $userName 👋',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Text(
                      'Discover amazing places!',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.notifications_none,
                  color: Colors.deepOrangeAccent,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NotificationScreen(),
                    ),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 20),

          TextField(
            decoration: InputDecoration(
              hintText: 'Search for destinations...',
              prefixIcon: const Icon(
                Icons.search,
                color: Colors.deepOrangeAccent,
              ),
              filled: true,
              fillColor: Colors.grey[100],
              contentPadding: const EdgeInsets.symmetric(
                vertical: 0,
                horizontal: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Recommended for You',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          SizedBox(
            height: w * 0.45,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: sampleDestinations.length,
              itemBuilder: (ctx, i) {
                final d = sampleDestinations[i];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => DetailScreen(dest: d)),
                    );
                  },
                  child: Container(
                    width: w * 0.55,
                    margin: const EdgeInsets.only(right: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(0, 4),
                        ),
                      ],
                      image: DecorationImage(
                        image: NetworkImage(d.imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(14),
                            bottomRight: Radius.circular(14),
                          ),
                        ),
                        child: Text(
                          d.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Popular Destinations',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          ...sampleDestinations.map((d) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: DestinationCard(
                dest: d,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DetailScreen(dest: d)),
                  );
                },
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
