import 'package:flutter/material.dart';

import 'Colors.dart';
import 'contact.dart';

class ContactCard extends StatelessWidget {
  final Contact contact;
  final VoidCallback onDelete;

  const ContactCard({super.key, required this.contact, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    const textStyle = TextStyle(
      color: Color(0xFF4A5568),
      fontWeight: FontWeight.bold,
    );
    return Container(
      decoration: BoxDecoration(
        color: ColorApp.goldColor,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: contact.image != null
                      ? Image.memory(contact.image!, fit: BoxFit.cover)
                      : ColoredBox(
                          color: const Color(0xFFF0E6D2),
                          child: Icon(
                            Icons.person,
                            size: 54,
                            color: ColorApp.primaryColor,
                          ),
                        ),
                ),
                Positioned(
                  bottom: 8,
                  left: 6,
                  right: 6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0E6D2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      contact.name,
                      style: textStyle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Tooltip(
            message: contact.email,
            child: Text(
              contact.email,
              style: textStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Tooltip(
            message: contact.phone,
            child: Text(
              contact.phone,
              style: textStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: const Size(0, 40),
              ),
              onPressed: onDelete,
              icon: const Icon(Icons.delete, size: 18),
              label: const Text('Delete'),
            ),
          ),
        ],
      ),
    );
  }
}
