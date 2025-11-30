import 'dart:io';

class Event {
  String name;
  String date;
  File? image;
  List<String> guests;

  Event({required this.name, required this.date, this.image, List<String>? guests})
      : guests = guests ?? [];
}
