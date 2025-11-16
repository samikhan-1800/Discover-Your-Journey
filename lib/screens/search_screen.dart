import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/destination.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final results = sampleDestinations.where((d) {
      final q = query.toLowerCase();
      return d.title.toLowerCase().contains(q) ||
          d.location.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Destination'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search destination',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (v) => setState(() => query = v),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: results.length,
              itemBuilder: (ctx, i) {
                final d = results[i];
                return ListTile(
                  leading: Image.network(
                    d.imageUrl,
                    width: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(d.title),
                  subtitle: Text(d.location),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => DetailScreen(dest: d)),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
