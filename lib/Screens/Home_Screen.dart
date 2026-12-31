import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

import '../Class/Colors.dart';
import '../Class/ContactCard.dart';
import '../Class/contact.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String routeName = 'home_screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Contact> contacts = [];

  Future<void> _openAddContact() async {
    final contact = await showModalBottomSheet<Contact>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 560),
      backgroundColor: ColorApp.primaryColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) => const _AddContactSheet(),
    );
    if (contact != null && mounted) {
      setState(() => contacts.add(contact));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorApp.primaryColor,
      appBar: AppBar(
        backgroundColor: ColorApp.primaryColor,
        title: Image.asset(
          'assets/images/logos/logo.png',
          fit: BoxFit.contain,
          height: 48,
          width: 130,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (contacts.isEmpty) {
                  final size = (constraints.maxWidth * .78)
                      .clamp(140.0, 360.0)
                      .toDouble();
                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
                    child: SizedBox(
                      width: constraints.maxWidth,
                      child: Column(
                        children: [
                          Lottie.asset(
                            'assets/animations/empty_list.json',
                            width: size,
                            height: size,
                            fit: BoxFit.contain,
                          ),
                          Text(
                            'There is No Contacts Added Here',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: ColorApp.goldColor,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                final columns = constraints.maxWidth < 340
                    ? 1
                    : (constraints.maxWidth / 175).floor().clamp(2, 5).toInt();
                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    mainAxisExtent: columns == 1 ? 286 : 270,
                  ),
                  itemCount: contacts.length,
                  itemBuilder: (context, index) => ContactCard(
                    contact: contacts[index],
                    onDelete: () => setState(() => contacts.removeAt(index)),
                  ),
                );
              },
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddContact,
        backgroundColor: ColorApp.goldColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        tooltip: 'Add contact',
        child: Icon(Icons.add, color: ColorApp.primaryColor),
      ),
    );
  }
}

class _AddContactSheet extends StatefulWidget {
  const _AddContactSheet();

  @override
  State<_AddContactSheet> createState() => _AddContactSheetState();
}

class _AddContactSheetState extends State<_AddContactSheet> {
  String userName = 'User Name';
  String email = 'example@email.com';
  String phone = '+200000000000';
  Uint8List? image;

  Future<void> _pickImage() async {
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1000,
        imageQuality: 85,
      );
      if (picked == null) return;
      final bytes = await picked.readAsBytes();
      if (mounted) setState(() => image = bytes);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to open image. Please try again.'),
          ),
        );
      }
    }
  }

  Widget _field(
    String label,
    ValueChanged<String> onChanged, {
    TextInputType? keyboardType,
  }) {
    return TextField(
      onChanged: onChanged,
      keyboardType: keyboardType,
      style: TextStyle(color: ColorApp.OfWhite, fontWeight: FontWeight.bold),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: ColorApp.goldColor),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: ColorApp.goldColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: ColorApp.goldColor, width: 2),
        ),
      ),
    );
  }

  Widget _previewText(String value) => Text(
    value,
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(color: ColorApp.goldColor, fontSize: 15),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final imageSize = (constraints.maxWidth * .36)
                  .clamp(76.0, 150.0)
                  .toDouble();
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Semantics(
                        label: 'Choose contact photo',
                        button: true,
                        child: GestureDetector(
                          onTap: _pickImage,
                          child: Container(
                            width: imageSize,
                            height: imageSize,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: ColorApp.goldColor,
                                width: 2,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: image == null
                                  ? Lottie.asset(
                                      'assets/animations/image_picker.json',
                                      fit: BoxFit.contain,
                                    )
                                  : Image.memory(image!, fit: BoxFit.cover),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _previewText(userName),
                            Divider(color: ColorApp.goldColor, height: 18),
                            _previewText(email),
                            Divider(color: ColorApp.goldColor, height: 18),
                            _previewText(phone),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _field(
                    'User Name',
                    (value) => setState(
                      () =>
                          userName = value.trim().isEmpty ? 'User Name' : value,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _field(
                    'Email',
                    (value) => setState(
                      () => email = value.trim().isEmpty
                          ? 'example@email.com'
                          : value,
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 10),
                  _field(
                    'Phone',
                    (value) => setState(
                      () => phone = value.trim().isEmpty
                          ? '+200000000000'
                          : value,
                    ),
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorApp.goldColor,
                      ),
                      onPressed: () => Navigator.pop(
                        context,
                        Contact(
                          name: userName,
                          email: email,
                          phone: phone,
                          image: image,
                        ),
                      ),
                      child: Text(
                        'Add User',
                        style: TextStyle(
                          color: ColorApp.primaryColor,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
