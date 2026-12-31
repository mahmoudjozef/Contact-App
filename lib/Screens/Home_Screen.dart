import 'dart:io';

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
  ///use in elevatedbotoon
  void addContactToList() {
    setState(() {
      contacts.add(Contact(
          name: userName, email: email, phone: phone, image: image));
      userName = 'User Name';
      email = 'example@email.com';
      phone = '+200000000000';
      image = null;
    });
  }
  ///textFeild
  String userName = 'User Name';
  String email = 'example@email.com';
  String phone = '+200000000000';

  ///---------------------------
  File? image;
  final ImagePicker picker = ImagePicker();
  ///---------------------------
List<Contact> contacts = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorApp.primaryColor,
      appBar: AppBar(
        backgroundColor: ColorApp.primaryColor,
        title: Image.asset(
          'assets/images/logos/logo.png',
          fit: BoxFit.contain,
          height: 130,
          width: 130,
        ),
      ),
      body:
      contacts.isEmpty?

      SingleChildScrollView(
        child: Column(
          children: [
            Lottie.asset('assets/animations/empty_list.json'),
            Text('There is No Contacts Added Here',style: TextStyle(color: ColorApp.goldColor, fontSize: 20),),
          ],
        ),
      )
      :GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10,childAspectRatio: 1.0/1.5),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
        return ContactCard(contact: contacts[index],
        onDelete: () {
          setState(() {
            contacts.removeAt(index);
          });
        },
        );
      },

      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add, color: ColorApp.primaryColor),
        backgroundColor: ColorApp.goldColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        onPressed: () {
          showModalBottomSheet(
            // isScrollControlled: true,
            context: context,builder: (context) {
              return StatefulBuilder(
                builder: (context, setState) {
                  return Container(
                    decoration: BoxDecoration(
                      color: ColorApp.primaryColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    padding:  EdgeInsets.all(20),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ///image in bottomSheet
                              GestureDetector(
                                onTap: ()
                                ///Ai
                                async {
                                  // ٣. هذه هي دالة اختيار الصورة بالكامل
                                  var pickImage = await picker.pickImage(
                                    source: ImageSource.gallery,
                                  );
                                  if (pickImage != null) {
                                    // ٤. نستخدم setState الخاصة بالـ Sheet لتحديث الواجهة فوراً
                                    setState(() {
                                      image = File(pickImage.path);
                                    });
                                  }
                                },
                                child: Container(
                                  width: 150,
                                  height: 150,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    border: Border.all(
                                      color: ColorApp.goldColor,
                                      width: 3,
                                    ),
                                  ),
                                    child: Container(

                                    ///Ai
                                    // ٦. هنا نعرض الصورة لو موجودة، أو الأنيميشن لو غير موجودة
                                    child: image == null ? Lottie.asset('assets/animations/image_picker.json', fit: BoxFit.cover,)
                                        : Image.file(image!, fit: BoxFit.cover),
                                  ),
                                ),
                              ),
                              SizedBox(width: 15),

                              ///text image
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      userName,
                                      style: TextStyle(
                                        color: ColorApp.goldColor,
                                        fontSize: 16,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Divider(
                                      color: ColorApp.goldColor.withOpacity(
                                        0.7,
                                      ),
                                      height: 25,
                                    ),
                                    Text(
                                      email,
                                      style: TextStyle(
                                        color: ColorApp.goldColor,
                                        fontSize: 16,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Divider(
                                      color: ColorApp.goldColor.withOpacity(
                                        0.7,
                                      ),
                                      height: 25,
                                    ),
                                    Text(
                                      phone,
                                      style: TextStyle(
                                        color: ColorApp.goldColor,
                                        fontSize: 16,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),

                          ///TextField in bottomSheet
                          TextField(
                            onChanged: (value) {
                              setState(() {
                                userName = value.isNotEmpty
                                    ? value
                                    : 'User Name';
                              });
                            },

                            style: TextStyle(
                              color: ColorApp.OfWhite,
                              fontWeight: FontWeight.bold,
                            ),
                            decoration: InputDecoration(
                              labelText: 'User Name',
                              labelStyle: TextStyle(color: ColorApp.goldColor),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                  color: ColorApp.goldColor,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                  color: ColorApp.goldColor,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          TextField(
                            onChanged: (value) {
                              setState(() {
                                email = value.isNotEmpty
                                    ? value
                                    : 'example@email.com';
                              });
                            },
                            style: TextStyle(
                              color: ColorApp.OfWhite,
                              fontWeight: FontWeight.bold,
                            ),
                            decoration: InputDecoration(
                              labelText: 'Email',
                              labelStyle: TextStyle(color: ColorApp.goldColor),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                  color: ColorApp.goldColor,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                  color: ColorApp.goldColor,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          TextField(
                            onChanged: (value) {
                              setState(() {
                                phone = value.isNotEmpty
                                    ? value
                                    : '+200000000000';
                              });
                            },
                            style: TextStyle(
                              color: ColorApp.OfWhite,
                              fontWeight: FontWeight.bold,
                            ),
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              labelText: 'Phone',
                              labelStyle: TextStyle(color: ColorApp.goldColor),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                  color: ColorApp.goldColor,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                  color: ColorApp.goldColor,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                           SizedBox(height: 20),
                          ///boton
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ColorApp.goldColor,
                              ),
                              onPressed: () {
                                addContactToList();
                                Navigator.pop(context);
                              },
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
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
