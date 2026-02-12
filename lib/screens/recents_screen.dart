import 'package:flutter/material.dart';
import '../data/fake_data.dart';

class RecentsScreen extends StatelessWidget {
  const RecentsScreen({super.key});

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 60) {
      return 'Hace ${diff.inMinutes} min';
    } else if (diff.inHours < 24) {
      return 'Hace ${diff.inHours} h';
    } else if (diff.inDays == 1) {
      return 'Ayer';
    } else {
      return 'Hace ${diff.inDays} días';
    }
  }

  IconData _callTypeIcon(CallType type) {
    switch (type) {
      case CallType.incoming:
        return Icons.call_received;
      case CallType.outgoing:
        return Icons.call_made;
      case CallType.missed:
        return Icons.call_missed;
    }
  }

  Color _callTypeColor(CallType type) {
    switch (type) {
      case CallType.incoming:
        return Colors.blue;
      case CallType.outgoing:
        return Colors.green;
      case CallType.missed:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8),
      itemCount: recentCalls.length,
      itemBuilder: (context, index) {
        final call = recentCalls[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: call.contact.avatarColor,
            child: Text(
              call.contact.initials,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          title: Text(
            call.contact.name,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: call.type == CallType.missed ? Colors.red : Colors.black87,
            ),
          ),
          subtitle: Row(
            children: [
              Icon(
                _callTypeIcon(call.type),
                size: 14,
                color: _callTypeColor(call.type),
              ),
              const SizedBox(width: 4),
              Text(
                _formatDate(call.date),
                style: TextStyle(color: Colors.grey[600], fontSize: 13),
              ),
              if (call.duration.isNotEmpty) ...[
                Text(
                  '  ·  ${call.duration}',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ],
          ),
          trailing: IconButton(
            icon: Icon(Icons.call, color: Colors.grey[600]),
            onPressed: () {},
          ),
        );
      },
    );
  }
}
