// ignore_for_file: unnecessary_import, file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SearchScreenBady extends StatelessWidget {
  const SearchScreenBady({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){},
      child: Stack(
        children: [
          Container(
            height: 120,
            width: double.infinity,
            color: Colors.orange,
          ),
          Positioned(
            left: 2,
            child: Image.asset(
              'assets/image-1.jpg',
              height: 120,
            ),
          ),
          Positioned(
            right: 60,
            top: 15,
            child: Text(
              "name product",
              style:
                  Theme.of(context).textTheme.headline1!.copyWith(fontSize: 20),
            ),
          ),
          Positioned(
            left: 220,
            top: 60,
            child: Text(
              "Name Store",
              style:
                  Theme.of(context).textTheme.headline1!.copyWith(fontSize: 20),
            ),
          ),
        ],
      ),
    );
  }
}
