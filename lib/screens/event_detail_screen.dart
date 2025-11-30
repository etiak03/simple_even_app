import 'package:flutter/material.dart';
import '../models/event.dart';

class EventDetailScreen extends StatefulWidget {
  final Event event;
  EventDetailScreen({required this.event});

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  final guestController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.event.name)),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            if (widget.event.image != null)
              Image.file(widget.event.image!, height: 150),
            Text("Date: ${widget.event.date}"),
            SizedBox(height: 20),
            TextField(controller: guestController, decoration: InputDecoration(labelText: "Your Name")),
            ElevatedButton(
              onPressed: () {
                if (guestController.text.isNotEmpty) {
                  setState(() {
                    widget.event.guests.add(guestController.text);
                    guestController.clear();
                  });
                }
              },
              child: Text("RSVP"),
            ),
            SizedBox(height: 20),
            Text("Guest List:", style: TextStyle(fontWeight: FontWeight.bold)),
            ...widget.event.guests.map((g) => Text(g)).toList(),
          ],
        ),
      ),
    );
  }
}
