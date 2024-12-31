// ignore_for_file: prefer_const_constructors, deprecated_member_use

import 'package:flutter/material.dart';

class Favorit extends StatelessWidget {
  const Favorit({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.orange,
          elevation: 0,
          title: Text(
            'Favorites',
            style: Theme.of(context).textTheme.headline1!.copyWith(
                  color: Colors.grey[800],
                ),
          ),
          centerTitle: true,
        ),
        body: Center(
          child: Text('baraa'),
        ));
  }
}
