// ignore_for_file: prefer_const_constructors, deprecated_member_use, sized_box_for_whitespace, unnecessary_import, file_names

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class BodyOfCard extends StatelessWidget {
  const BodyOfCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              height: 120,
              width: double.infinity,
              color: Colors.orange[300],
            ),
            Positioned(
              left: 2,
              child: Image.asset(
                'assets/image-1.jpg',
                height: 120,
              ),
            ),
            Positioned(
              right: 100,
              top: 15,
              child: Text(
                "name product",
                style: Theme.of(context)
                    .textTheme
                    .headline1!
                    .copyWith(fontSize: 20),
              ),
            ),
            Positioned(
              left: 180,
              top: 60,
              child: Text(
                r"$prise",
                style: Theme.of(context)
                    .textTheme
                    .headline1!
                    .copyWith(fontSize: 20),
              ),
            ),
            Positioned(
              right: 5,
              top: 0,
              child: IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.add,
                  size: 40,
                ),
              ),
            ),
            Positioned(
              right: 25,
              bottom: 35,
              child: Text(
                "0",
                style: TextStyle(fontSize: 35),
              ),
            ),
            Positioned(
              right: 5,
              bottom: 0,
              child: IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.remove,
                  size: 40,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
