import 'package:flutter/material.dart';
import '../models/event.dart';
import 'create_event_screen.dart';
import 'event_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Event> events = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Events"),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          // Navigate to CreateEventScreen and get new event
          final newEvent = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => CreateEventScreen()),
          );

          if (newEvent != null) {
            setState(() {
              events.add(newEvent);
            });
          }
        },
      ),
      body: events.isEmpty
          ? Center(child: Text("No events created"))
          : ListView.builder(
              itemCount: events.length,
              itemBuilder: (context, index) {
                final event = events[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    leading: event.image != null
                        ? Image.file(event.image!, width: 50, height: 50, fit: BoxFit.cover)
                        : Icon(Icons.event),
                    title: Text(event.name),
                    subtitle: Text(event.date),
                    trailing: Text("${event.guests.length} Guests"),
                    onTap: () async {
                      // Navigate to event detail screen
                      final updatedEvent = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EventDetailScreen(event: event),
                        ),
                      );

                      if (updatedEvent != null) {
                        setState(() {
                          events[index] = updatedEvent;
                        });
                      }
                    },
                  ),
                );
              },
            ),
    );
  }
}
