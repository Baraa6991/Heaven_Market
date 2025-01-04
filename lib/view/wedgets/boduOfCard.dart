// ignore_for_file: prefer_const_constructors, deprecated_member_use, sized_box_for_whitespace, unnecessary_import, file_names

import 'package:delivery_app/controller/cardController.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class BodyOfCard extends StatelessWidget {
  const BodyOfCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final CardControllerControllerImp controllerImp =
        Get.put(CardControllerControllerImp());

    return Obx(() {
      if (controllerImp.cartItems.isEmpty) {
        return Center(
          child: Text(
            "No items in the cart",
            style: Theme.of(context).textTheme.headline1,
          ),
        );
      }

      return Column(
        children: controllerImp.cartItems.map((item) {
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
                    child: Image.network(
                      item['productImage'],
                      height: 120,
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    left: 180,
                    top: 15,
                    child: Text(
                      item['productName'],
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
                      "\$${item['produtprise'].toStringAsFixed(2)}", 
                      style: Theme.of(context).textTheme.headline1!.copyWith(
                            fontSize: 18,
                          ),
                    ),
                  ),
                  Positioned(
                    right: 5,
                    top: 0,
                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.update_outlined,
                        size: 40,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 5,
                    bottom: 0,
                    child: IconButton(
                      onPressed: () {
                        controllerImp.cartItems.remove(item);
                      },
                      icon: Icon(
                        Icons.delete_outlined,
                        size: 40,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10,),
            ],
          );
          
        }).toList(),
      );
    });
  }
}
