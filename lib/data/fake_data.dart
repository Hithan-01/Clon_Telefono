import 'package:flutter/material.dart';

class Contact {
  final String name;
  final String number;
  final Color avatarColor;
  final bool isFavorite;

  const Contact({
    required this.name,
    required this.number,
    required this.avatarColor,
    this.isFavorite = false,
  });

  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name[0].toUpperCase();
  }
}

enum CallType { incoming, outgoing, missed }

class CallRecord {
  final Contact contact;
  final CallType type;
  final DateTime date;
  final String duration;

  const CallRecord({
    required this.contact,
    required this.type,
    required this.date,
    required this.duration,
  });
}

final List<Contact> allContacts = [
  Contact(name: 'Ana García', number: '+52 55 1234 5678', avatarColor: Colors.blue, isFavorite: true),
  Contact(name: 'Bruno Martínez', number: '+52 55 2345 6789', avatarColor: Colors.red),
  Contact(name: 'Carlos López', number: '+52 55 3456 7890', avatarColor: Colors.green, isFavorite: true),
  Contact(name: 'Diana Hernández', number: '+52 55 4567 8901', avatarColor: Colors.purple),
  Contact(name: 'Eduardo Sánchez', number: '+52 55 5678 9012', avatarColor: Colors.orange, isFavorite: true),
  Contact(name: 'Fernanda Ruiz', number: '+52 55 6789 0123', avatarColor: Colors.teal),
  Contact(name: 'Gabriel Torres', number: '+52 55 7890 1234', avatarColor: Colors.indigo),
  Contact(name: 'Helena Díaz', number: '+52 55 8901 2345', avatarColor: Colors.pink, isFavorite: true),
  Contact(name: 'Iván Morales', number: '+52 55 9012 3456', avatarColor: Colors.cyan),
  Contact(name: 'Julia Castro', number: '+52 55 0123 4567', avatarColor: Colors.amber),
  Contact(name: 'Kevin Romero', number: '+52 55 1111 2222', avatarColor: Colors.deepPurple, isFavorite: true),
  Contact(name: 'Laura Flores', number: '+52 55 3333 4444', avatarColor: Colors.lightBlue),
  Contact(name: 'Miguel Vargas', number: '+52 55 5555 6666', avatarColor: Colors.brown),
  Contact(name: 'Natalia Reyes', number: '+52 55 7777 8888', avatarColor: Colors.deepOrange),
  Contact(name: 'Oscar Mendoza', number: '+52 55 9999 0000', avatarColor: Colors.blueGrey),
];

final List<Contact> favoriteContacts =
    allContacts.where((c) => c.isFavorite).toList();

final List<CallRecord> recentCalls = [
  CallRecord(
    contact: allContacts[0],
    type: CallType.incoming,
    date: DateTime.now().subtract(const Duration(minutes: 15)),
    duration: '3:42',
  ),
  CallRecord(
    contact: allContacts[3],
    type: CallType.missed,
    date: DateTime.now().subtract(const Duration(hours: 1)),
    duration: '',
  ),
  CallRecord(
    contact: allContacts[7],
    type: CallType.outgoing,
    date: DateTime.now().subtract(const Duration(hours: 2)),
    duration: '12:05',
  ),
  CallRecord(
    contact: allContacts[1],
    type: CallType.incoming,
    date: DateTime.now().subtract(const Duration(hours: 5)),
    duration: '1:20',
  ),
  CallRecord(
    contact: allContacts[4],
    type: CallType.missed,
    date: DateTime.now().subtract(const Duration(days: 1)),
    duration: '',
  ),
  CallRecord(
    contact: allContacts[10],
    type: CallType.outgoing,
    date: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
    duration: '5:33',
  ),
  CallRecord(
    contact: allContacts[2],
    type: CallType.incoming,
    date: DateTime.now().subtract(const Duration(days: 1, hours: 8)),
    duration: '0:45',
  ),
  CallRecord(
    contact: allContacts[6],
    type: CallType.outgoing,
    date: DateTime.now().subtract(const Duration(days: 2)),
    duration: '8:12',
  ),
  CallRecord(
    contact: allContacts[9],
    type: CallType.missed,
    date: DateTime.now().subtract(const Duration(days: 3)),
    duration: '',
  ),
  CallRecord(
    contact: allContacts[13],
    type: CallType.incoming,
    date: DateTime.now().subtract(const Duration(days: 4)),
    duration: '2:58',
  ),
];
