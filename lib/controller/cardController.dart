// ignore_for_file: unnecessary_import, non_constant_identifier_names, file_names

import 'package:delivery_app/core/Apis/ExceptionsHandle.dart';
import 'package:delivery_app/core/Apis/Network.dart';
import 'package:delivery_app/core/Apis/Urls.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

abstract class CardController extends GetxController {
  Future<void> AddToCard({
    required int quantity,
    required int storeId,
    required int productId,
    required String productName,
    required String productImage,
    required double produtprise,
  });
  // Confirmorder();
}

class CardControllerControllerImp extends CardController {
  RxBool isLoading = false.obs;
  RxList<Map<String, dynamic>> cartItems = <Map<String, dynamic>>[].obs;

  @override
  Future<void> AddToCard({
    required int quantity,
    required int storeId,
    required int productId,
    required String productName,
    required String productImage,
    required double produtprise,
  }) async {
    isLoading.value = true;

     try {
    // التحقق من وجود المنتج بنفس productId و storeId
    final existingItemIndex = cartItems.indexWhere(
      (item) => item['productId'] == productId && item['storeId'] == storeId,
    );

    if (existingItemIndex != -1) {
      // إذا كان المنتج موجودًا بنفس productId و storeId
      Get.snackbar(
        "Notice",
        "The product is already in the cart.",
      snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
    } else {
      // إذا لم يكن المنتج موجودًا، قم بإضافته
      final response = await Network.postData(
        url: "${Urls.auth}/cart",
        data: {
          "quantity": quantity,
          "store_id": storeId,
          "product_id": productId,
        },
      );

      if (response.statusCode == 200 && response.data['successful']) {
        cartItems.add({
          "productId": productId,
          "storeId": storeId, 
          "productName": productName,
          "productImage": productImage,
          "produtprise": produtprise,
        });

        Get.snackbar(
          "Success",
          response.data['message'],
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Error",
          response.data['message'] ?? "Failed to add item to cart",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }
  } on DioException catch (e) {
    String errorMessage = exceptionsHandle(error: e);
    Get.snackbar(
      "Error",
      errorMessage,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  } finally {
    isLoading.value = false;
  }
}

  // @override
  // Future<void> Confirmorder() async {
  //   isLoading.value = true;
  //   update();

  //   try {
  //     final response = await Network.postData(
  //       url: "${Urls.auth}/order", // الرابط لتأكيد الطلب
  //       data: {}, // في حال كانت هناك بيانات لازمة لتأكيد الطلب يمكنك إرسالها هنا
  //     );

  //     if (response.statusCode == 200 && response.data['successful']) {
  //       // إذا تم تأكيد الطلب بنجاح، عرض رسالة تأكيدية
  //       Get.snackbar(
  //         "Order Confirmed",
  //         response.data['message'],
  //         snackPosition: SnackPosition.BOTTOM,
  //         backgroundColor: Colors.green,
  //         colorText: Colors.white,
  //       );

  //       // مسح بيانات السلة هنا
  //       await clearCart();

  //     } else {
  //       // في حال فشل تأكيد الطلب
  //       Get.snackbar(
  //         "Error",
  //         response.data['message'] ?? "Failed to confirm order",
  //         snackPosition: SnackPosition.BOTTOM,
  //         backgroundColor: Colors.red,
  //         colorText: Colors.white,
  //       );
  //     }
  //   } on DioException catch (e) {
  //     String errorMessage = exceptionsHandle(error: e);
  //     Get.snackbar(
  //       "Error",
  //       errorMessage,
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.red,
  //       colorText: Colors.white,
  //     );
  //   } finally {
  //     isLoading.value = false;
  //     update();
  //   }
  // }

  // // وظيفة لتفريغ السلة بعد تأكيد الطلب
  // Future<void> clearCart() async {
  //   try {
  //     final response = await Network.deleteData(
  //       url: "${Urls.auth}/cart", // رابط حذف كل العناصر من السلة
  //     );

  //     if (response.statusCode == 200 && response.data['successful']) {
  //       Get.snackbar(
  //         "Cart Cleared",
  //         "Your cart has been cleared after order confirmation.",
  //         snackPosition: SnackPosition.BOTTOM,
  //         backgroundColor: Colors.green,
  //         colorText: Colors.white,
  //       );
  //     } else {
  //       Get.snackbar(
  //         "Error",
  //         response.data['message'] ?? "Failed to clear cart",
  //         snackPosition: SnackPosition.BOTTOM,
  //         backgroundColor: Colors.red,
  //         colorText: Colors.white,
  //       );
  //     }
  //   } catch (e) {
  //     Get.snackbar(
  //       "Error",
  //       "Failed to clear cart",
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.red,
  //       colorText: Colors.white,
  //     );
  //   }
  // }
}
