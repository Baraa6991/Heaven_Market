// ignore_for_file: deprecated_member_use, prefer_const_constructors, unnecessary_import, file_names

import 'package:delivery_app/view/screens/home/oldFatorasBody.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class OldFatoras extends StatelessWidget {
  const OldFatoras({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            'Old Fatoras',
            style: Theme.of(context).textTheme.headline1!.copyWith(
                  color: Colors.grey[800],
                ),
          ),
        ),
        centerTitle: true,
      ),
      body: GridView.builder(
        itemCount: 6,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          childAspectRatio: 0.7,
          mainAxisSpacing: 30,
          crossAxisSpacing: 30,
        ),
        itemBuilder: (ctx, index) {
          return OldFatorasBody();
        },
      ),
    );
  }
}
