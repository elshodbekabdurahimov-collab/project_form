import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  String nickname = "";
  String? profilePhoto;

  @override
  void initState() {
    super.initState();
    getName();
  }

  Future<void> getName() async {
    final miya = await SharedPreferences.getInstance();

    setState(() {
      nickname = miya.getString("name") ?? "John";
      profilePhoto = miya.getString("profilePhoto");
    });
  }

  Future<void> chooseImage(ImageSource source) async {
    final picker = ImagePicker();

    final rasm = await picker.pickImage(source: source);

    if(rasm != null){
      setState(() {
        profilePhoto = rasm.path;
      });

      final miya = await SharedPreferences.getInstance();
      miya.setString("profilePhoto", rasm.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      appBar: AppBar(
        title: Text("Welcome Profile , ${nickname}"),
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: Colors.brown.shade900,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 30), // biroz yuqoriga joylash uchun
            Stack(
              children: [
                CircleAvatar(
                  radius: 100,
                  backgroundColor: Colors.teal.shade200,
                  backgroundImage: profilePhoto != null
                      ? FileImage(File(profilePhoto!))
                      : const AssetImage("assets/profile.jpg") as ImageProvider,
                ),
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: InkWell(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) => Container(
                          height: 350,
                          padding: EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                leading: Icon(Icons.camera_alt, size: 25,),
                                title: Text("Rasmga oling", style: TextStyle(fontSize: 19),),
                                onTap: (){
                                  Navigator.pop(context);
                                  chooseImage(ImageSource.camera);
                                },
                              ),
                              ListTile(
                                title: Text("Gallareydan tanlang", style: TextStyle(fontSize: 19)),
                                leading: Icon(Icons.photo, size: 25,),
                                onTap: (){
                                  Navigator.pop(context);
                                  chooseImage(ImageSource.gallery);
                                },
                              )
                            ],
                          ),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.teal,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.edit,
                        size: 24,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Text(
              "${nickname}",
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 19
              ),
            ),
            SizedBox(height: 10),
            // Yangi qo‘shilgan bio/email qismi
            Text(
              "dasturchi@example.com",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
