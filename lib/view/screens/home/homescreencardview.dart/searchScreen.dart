// ignore_for_file: deprecated_member_use, prefer_const_constructors, unnecessary_import, file_names

import 'package:delivery_app/controller/homepage_controller.dart';
import 'package:delivery_app/core/constant/route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            "Searsh Screen",
            style: Theme.of(context).textTheme.headline1!.copyWith(
                  color: Colors.grey[800],
                ),
          ),
        ),
        centerTitle: true,
      ),
      body: GetBuilder<HomePageControllerImp>(
        builder: (controller) {
          return 
          // controller.searchedProducts.isEmpty
          //     ? Center(child: Text("لا توجد منتجات مطابقة للبحث"))
          //     : 
              ListView.builder(
                  itemCount: 6,
                  
                  itemBuilder: (ctx, index) {
                    return InkWell(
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
                              // product['image'],
                              'assets/image-1.jpg',
                              height: 120,
                            ),
                          ),
                          Positioned(
                            right: 130,
                            top: 15,
                            child: Text(
                              // product['product_name'],
                              'product',
                              style: Theme.of(context)
                                  .textTheme
                                  .headline1!
                                  .copyWith(fontSize: 20),
                            ),
                          ),
                          Positioned(
                            left: 220,
                            top: 60,
                            child: Text(
                              // product['store_name'],
                              'store',
                              style: Theme.of(context)
                                  .textTheme
                                  .headline1!
                                  .copyWith(fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
        },
      ),
    );
  }
}
