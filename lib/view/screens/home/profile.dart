// ignore_for_file: deprecated_member_use, prefer_const_constructors

import 'package:delivery_app/controller/profilController.dart';
import 'package:delivery_app/view/wedgets/loginButton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ProfilContollerImp contollerImp = Get.put(ProfilContollerImp());
    contollerImp.ProfilePhotoAndHistory();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            'Profile',
            style: Theme.of(context).textTheme.headline1!.copyWith(
                  color: Colors.grey[800],
                ),
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 40, top: 20),
        child: Column(
          children: [
            Obx(() {
              // عرض الصورة بناءً على الرابط المستلم
              return CircleAvatar(
                radius: 100,
                backgroundImage:
                    AssetImage('assets/image-1.jpg'), // صورة افتراضية
                foregroundImage: contollerImp.userProfileImage.value.isNotEmpty
                    ? NetworkImage(contollerImp.userProfileImage.value)
                    : null,
              );
            }),
            SizedBox(
              height: 40,
            ),
            Text(
              "Name",
              style: Theme.of(context).textTheme.headline1,
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              "hestory of create account",
              style: Theme.of(context).textTheme.bodyText1,
            ),
            SizedBox(
              height: 40,
            ),
            LogInButton(
              () {},
              title: "LogOut",
              color: Colors.orange,
            ),
            SizedBox(
              height: 20,
            ),
            LogInButton(
              () {},
              title: "Chenge Language",
              color: Colors.orange,
            ),
            SizedBox(
              height: 20,
            ),
            LogInButton(
              () {
                contollerImp.OldFatorasFunction();
              },
              title: "Old Fatora",
              color: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }
}
