import 'package:flutter/material.dart';
import '../Class/Colors.dart';
import '../Class/contact.dart';

class ContactCard extends StatelessWidget {
  Contact contact;
  VoidCallback onDelete;
  ContactCard({
    super.key,
    required this.contact,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 286,
      width: 177,
      margin:  EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color:  Color(0xffFFF1D4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding:  EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15.0),
                    child: SizedBox(
                      width: 200,height: double.infinity,
                      child:
                      contact.image != null? Image.file(contact.image!, fit: BoxFit.cover) : Container(
                          child: Icon(Icons.person, size: 60)),
                    ),

                  ),
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: Container(
                      padding:  EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color:  Color(0xFFF0E6D2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child:  Text(
                        contact.name,
                        style: TextStyle(
                            color: Color(0xFF4A5568),
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Text(
              contact.email,
              style: TextStyle(
                  color: Color(0xFF4A5568), fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              contact.phone,
              style: TextStyle(
                  color: Color(0xFF4A5568), fontWeight: FontWeight.bold),
            ),

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize:  Size(double.infinity, 36),
              ),
              onPressed: () {onDelete();},
              icon:  Icon(
                Icons.delete,
                color: Colors.white,
              ),
              label:  Text(
                'Delete',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}