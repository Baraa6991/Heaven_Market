// ignore_for_file: prefer_const_constructors, unnecessary_import, file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class OldFatorasBody extends StatelessWidget {
  const OldFatorasBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 400,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.orange,
            width: 4.0,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Stack(
          children: [
            Container(
              height: 50,
              width: double.infinity,
              color: Colors.orange,
              child: Text(
                'history of Fatora',
                style: Theme.of(context)
                    .textTheme
                    .headline1!
                    .copyWith(fontSize: 30),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
