import 'dart:typed_data';

class Contact {
  String name;
  String email;
  String phone;
  Uint8List? image;
  Contact({
    required this.name,
    required this.email,
    required this.phone,
    this.image,
  });
}
