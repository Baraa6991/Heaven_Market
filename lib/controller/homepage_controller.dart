// ignore_for_file: non_constant_identifier_names, file_names, camel_case_types, unnecessary_overrides, avoid_print

import 'package:delivery_app/core/Apis/ExceptionsHandle.dart';
import 'package:delivery_app/core/Apis/Network.dart';
import 'package:delivery_app/core/Apis/Urls.dart';
import 'package:delivery_app/core/constant/route.dart';
import 'package:delivery_app/view/screens/home/card.dart';
import 'package:delivery_app/view/screens/home/favorit.dart';
import 'package:delivery_app/view/screens/home/profile.dart';
import 'package:delivery_app/view/screens/home/homescreencardview.dart/homepage.dart';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class HomePageController extends GetxController {
  goToStoresSreen(String categoryName, int categoryId);
  changePage(int currentpage);
  searchProducts(String query);
  GoToSearshScreen();
}

class HomePageControllerImp extends HomePageController {
  bool isSearch=false;
  int indexPage = 0;
  List<Map<String, dynamic>> categories = [];
  List<Map<String, dynamic>> searchedProducts = [];
  List<Widget> listpage = [
    const HomePage(),
    const Cardd(),
    const ProfileScreen(),
    const Favorit(),
  ];
  CeackSearch(String val) {
    if (val.isEmpty) {
      isSearch=false;
    }
    update(); 
  }
  OnSearchProducts(){
    isSearch=true;
    update();
  }
  @override
  goToStoresSreen(String categoryName, int categoryId) {
    Get.toNamed(
      Approute.storesscreen,
      arguments: {"categoryName": categoryName.tr, "categoryId": categoryId},
    );
  }

  Future<void> fetchCategories() async {
    try {
      dio.Response response = await Network.getData(url: Urls.home);
      if (response.statusCode == 200) {
        categories = List<Map<String, dynamic>>.from(response.data['data']);
      } else {
        throw Exception('Failed to load categories');
      }
    } on DioException catch (e) {
      throw Exception(exceptionsHandle(error: e));
    }
  }

  @override
  changePage(int currentpage) {
    indexPage = currentpage;
    update();
  }
  @override
  Future<void> searchProducts(String query) async {
  try {
    isSearch = true;
    update();

    final url = "${Urls.baseUrl}/search/$query";
    final response = await Network.getData(url: url);

    if (response.statusCode == 200) {
      final data = response.data['data'];
      searchedProducts = List<Map<String, dynamic>>.from(data[0]);
    } else {
      searchedProducts = [];
    }
  } catch (e) {
    searchedProducts = [];
    print("Error while searching: $e");
  } finally {
    update();
  }
}

  @override
  GoToSearshScreen() {
    Get.toNamed(Approute.searshscreen);
  }
// @override
//   Future<void> fetchSearchResults(String query) async {
//     try {
//       isLoading.value = true;

//       // إرسال الطلب مع الاستعلام
//       final response = await Network.getData(url: '${Urls.auth}/search/$query');
//       print("Response Data: ${response.data}");

//       if (response.statusCode == 200 && response.data['successful']) {
//         final fetchedProducts = response.data['data'] as List;

//         // تحويل البيانات إلى شكل مناسب
//         products.value = fetchedProducts.map((product) {
//           return {
//             "product_id": product['product_id'],
//             "product_name": product['product_name'],
//             "image": product['image'],
//             "price": product['price'].toString(),
//             "quantity": product['quantity'],
//             "store_name": product['store_name'],
//             "category": product['category']['category_name'],
//           };
//         }).toList();

//         print("Products fetched: ${products.value}");
//       } else {
//         Get.snackbar(
//           "Error",
//           response.data['message'] ?? "Failed to search products.",
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: Colors.red,
//           colorText: Colors.white,
//         );
//       }
//     } catch (error) {
//       print("Error: $error");
//       Get.snackbar(
//         "Error",
//         "An error occurred: ${error.toString()}",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }
}
