import 'package:flutter/material.dart';
import '../data/fake_data.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8),
      itemCount: favoriteContacts.length,
      itemBuilder: (context, index) {
        final contact = favoriteContacts[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: contact.avatarColor,
            radius: 24,
            child: Text(
              contact.initials,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          title: Text(
            contact.name,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          subtitle: Text(
            contact.number,
            style: TextStyle(color: Colors.grey[600], fontSize: 13),
          ),
          trailing: IconButton(
            icon: const Icon(Icons.star, color: Color(0xFFFBBC05)),
            onPressed: () {},
          ),
        );
      },
    );
  }
}
