// ignore_for_file: prefer_const_constructors, unnecessary_import, sized_box_for_whitespace, deprecated_member_use, avoid_unnecessary_containers

import 'package:delivery_app/controller/cardController.dart';
import 'package:delivery_app/core/constant/image.dart';
import 'package:delivery_app/view/wedgets/boduOfCard.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:lottie/lottie.dart';

class Cardd extends StatelessWidget {
  const Cardd({super.key});

  @override
  Widget build(BuildContext context) {
    CardControllerControllerImp controllerImp =
        Get.put(CardControllerControllerImp());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            'card',
            style: Theme.of(context).textTheme.headline1!.copyWith(
                  color: Colors.grey[800],
                ),
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.only(top: 10),
                height: 550,
                child:
                //  GridView.builder(
                  // itemCount: controllerImp.cartItems.length,
                  // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  //   crossAxisCount: 1,
                  //   childAspectRatio: 3,
                  //   mainAxisSpacing: 30,
                  //   crossAxisSpacing: 30,
                  // ),
                  // itemBuilder: (ctx, index) {
                  //   return 
                    BodyOfCard()
                  // },
                // ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Totle Prise",
                          style: Theme.of(context)
                              .textTheme
                              .headline1!
                              .copyWith(fontSize: 20),
                        ),
                        Text(
                          r"$Prise",
                          style: Theme.of(context)
                              .textTheme
                              .headline1!
                              .copyWith(fontSize: 20),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Obx(() {
                // إظهار حالة التحميل أثناء تأكيد الطلب
                return controllerImp.isLoading.value
                    ? Center(
                        child: Lottie.asset(ImageAssets.loading,
                            width: 250, height: 250))
                    : Container(
                        height: 60,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: MaterialButton(
                          onPressed: () {
                            // controllerImp.Confirmorder();
                          },
                          child: Text(
                            "Save",
                            style: Theme.of(context)
                                .textTheme
                                .headline1!
                                .copyWith(fontSize: 30),
                          ),
                        ),
                      );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
