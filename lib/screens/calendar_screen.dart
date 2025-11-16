import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'dart:math';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  final Map<DateTime, List<Map<String, String>>> bookings = {
    DateTime.utc(2025, 10, 25): [
      {
        'title': 'Trip to Skardu',
        'location': 'Gilgit-Baltistan',
        'time': '8:00 AM',
      },
    ],
    DateTime.utc(2025, 10, 28): [
      {
        'title': 'Hunza Valley Adventure',
        'location': 'Karimabad',
        'time': '7:30 AM',
      },
      {
        'title': 'Jeep Ride to Khunjerab Pass',
        'location': 'Hunza',
        'time': '12:00 PM',
      },
    ],
  };

  List<Map<String, String>> _getEventsForDay(DateTime day) {
    return bookings.entries
        .where(
          (e) =>
              e.key.year == day.year &&
              e.key.month == day.month &&
              e.key.day == day.day,
        )
        .map((e) => e.value)
        .expand((i) => i)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final selectedEvents = _selectedDay == null
        ? []
        : _getEventsForDay(_selectedDay!);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text(
          'My Bookings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TableCalendar(
                    firstDay: DateTime.utc(2020, 1, 1),
                    lastDay: DateTime.utc(2030, 12, 31),
                    focusedDay: _focusedDay,
                    selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        _selectedDay = selectedDay;
                        _focusedDay = focusedDay;
                      });
                    },
                    headerStyle: const HeaderStyle(
                      titleCentered: true,
                      formatButtonVisible: false,
                      titleTextStyle: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    daysOfWeekStyle: const DaysOfWeekStyle(
                      weekdayStyle: TextStyle(fontWeight: FontWeight.bold),
                      weekendStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.redAccent,
                      ),
                    ),
                    calendarStyle: CalendarStyle(
                      todayDecoration: BoxDecoration(
                        color: Colors.tealAccent.shade700,
                        shape: BoxShape.circle,
                      ),
                      selectedDecoration: const BoxDecoration(
                        color: Colors.deepPurple,
                        shape: BoxShape.circle,
                      ),
                      markerDecoration: const BoxDecoration(
                        color: Colors.orangeAccent,
                        shape: BoxShape.circle,
                      ),
                      markersAlignment: Alignment.bottomCenter,
                      markersMaxCount: 2,
                      selectedTextStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      todayTextStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    eventLoader: _getEventsForDay,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              if (selectedEvents.isEmpty)
                Container(
                  margin: const EdgeInsets.only(top: 40),
                  child: Column(
                    children: [
                      Icon(
                        Icons.event_busy,
                        color: Colors.grey.shade500,
                        size: 60,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'No trips booked on this day',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Trips:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...selectedEvents.map((e) => _buildTripCard(e)),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTripCard(Map<String, String> trip) {
    final random = Random();
    final colors = [
      Colors.teal,
      Colors.deepPurple,
      Colors.indigo,
      Colors.pinkAccent,
      Colors.orangeAccent,
    ];
    final color = colors[random.nextInt(colors.length)];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.8), color.withOpacity(0.6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.flight_takeoff, color: color),
        ),
        title: Text(
          trip['title']!,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          '${trip['location']} • ${trip['time']}',
          style: const TextStyle(color: Colors.white70),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.white),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Trip: ${trip['title']} selected'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }
}
