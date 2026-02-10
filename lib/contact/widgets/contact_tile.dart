import 'package:flutter/material.dart';
import '../model/contact_model.dart';
import '../../core/constants/app_strings.dart';

class ContactTile extends StatelessWidget {
  final ContactModel contact;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const ContactTile({
    super.key,
    required this.contact,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(contact.name),
      subtitle: Text('${contact.phone} • ${contact.type}'),
      leading: CircleAvatar(
        child: Text(contact.name[0].toUpperCase()),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: onDelete,
      ),
      onTap: onTap,
    );
  }
}
