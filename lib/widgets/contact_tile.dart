import 'package:flutter/material.dart';
import '../data/fake_data.dart';

class ContactTile extends StatelessWidget {
  final Contact contact;
  final VoidCallback? onTap;
  final Widget? trailing;

  const ContactTile({
    super.key,
    required this.contact,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: contact.avatarColor,
        child: Text(
          contact.initials,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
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
      trailing: trailing,
      onTap: onTap,
    );
  }
}
