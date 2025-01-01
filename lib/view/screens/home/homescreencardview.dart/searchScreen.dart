// ignore_for_file: deprecated_member_use, prefer_const_constructors, unnecessary_import, file_names

import 'package:delivery_app/view/screens/home/homescreencardview.dart/searchScreenBady.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Container(
            padding: EdgeInsets.only(top: 10),
            height: 550,
            child: GridView.builder(
              itemCount: 6,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                childAspectRatio: 3,
                mainAxisSpacing: 30,
                crossAxisSpacing: 30,
              ),
              itemBuilder: (ctx, index) {
                return SearchScreenBady();
              },
            ),
          ),
        ]
        ),
      ),
    );
  }
}
