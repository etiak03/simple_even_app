import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../models/event.dart';

class CreateEventScreen extends StatefulWidget {
  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final nameController = TextEditingController();
  final dateController = TextEditingController();
  File? image;

  Future pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => image = File(picked.path));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Event")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: InputDecoration(labelText: "Event Name")),
            TextField(controller: dateController, decoration: InputDecoration(labelText: "Event Date")),
            SizedBox(height: 10),
            ElevatedButton(onPressed: pickImage, child: Text("Pick Poster")),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                final event = Event(
                  name: nameController.text,
                  date: dateController.text,
                  image: image,
                );
                Navigator.pop(context, event);
              },
              child: Text("Create Event"),
            ),
          ],
        ),
      ),
    );
  }
}
