// ignore_for_file: deprecated_member_use, prefer_const_literals_to_create_immutables, prefer_const_constructors, avoid_unnecessary_containers, sort_child_properties_last

import 'package:delivery_app/view/screens/home/categories_screen.dart';
import 'package:delivery_app/view/screens/home/homescreencardview.dart/notificationicon.dart';
import 'package:delivery_app/view/screens/home/homescreencardview.dart/offerlist.dart';
import 'package:delivery_app/view/screens/home/homescreencardview.dart/sershfield.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ListView(
        children: [
          AppBar(
            backgroundColor: Colors.orange,
            elevation: 0,
            title: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                "Home Page",
                style: Theme.of(context).textTheme.headline1!.copyWith(
                      color: Colors.grey[800],
                    ),
              ),
            ),
            centerTitle: true,
          ),
          Container(
            margin: EdgeInsets.only(top: 10),
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                Expanded(
                  child: SershField(),
                ),
                SizedBox(width: 10),
                NotificationIcon()
              ],
            ),
          ),
          OfferList(),
          CategoriesScreen(),
        ],
      ),
    );
  }
}
