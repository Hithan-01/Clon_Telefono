import 'package:flutter/material.dart';
import '../data/fake_data.dart';
import '../widgets/contact_tile.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sorted = List<Contact>.from(allContacts)
      ..sort((a, b) => a.name.compareTo(b.name));

    return ListView.builder(
      padding: const EdgeInsets.only(top: 8),
      itemCount: sorted.length,
      itemBuilder: (context, index) {
        final contact = sorted[index];
        final showHeader = index == 0 ||
            sorted[index - 1].name[0] != contact.name[0];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showHeader)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                child: Text(
                  contact.name[0].toUpperCase(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ContactTile(
              contact: contact,
              trailing: IconButton(
                icon: Icon(Icons.call, color: Colors.grey[600]),
                onPressed: () {},
              ),
            ),
          ],
        );
      },
    );
  }
}
