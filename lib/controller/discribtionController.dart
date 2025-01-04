// ignore_for_file: file_names

import 'package:delivery_app/core/Apis/ExceptionsHandle.dart';
import 'package:delivery_app/core/Apis/Network.dart';
import 'package:delivery_app/core/Apis/Urls.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

abstract class DiscribtionController extends GetxController {
  fetchProductDetails(int categoryId, int storeId, int productId);
}

class DiscribtionControllerImp extends DiscribtionController {
  var isLoading = true.obs;
  var errorMessage = ''.obs;
  var productDescription = ''.obs;
  var productPrice = ''.obs;

  @override
  Future<void> fetchProductDetails(
      int categoryId, int storeId, int productId) async {
    try {
      dio.Response response = await Network.getData(
        url: Urls.getDicikrebtionByProducts(categoryId, storeId, productId),
      );

      if (response.statusCode == 200) {
        productDescription.value =
            response.data['data']['description'] ?? 'No description available';
        productPrice.value =
            (double.tryParse(response.data['data']['price']) ?? 0.0).toString();
      } else {
        errorMessage.value = 'فشل في جلب تفاصيل المنتج. حاول مرة أخرى.';
      }
    } on DioException catch (e) {
      errorMessage.value = exceptionsHandle(error: e);
    } catch (e) {
      errorMessage.value = 'حدث خطأ غير متوقع: $e';
    } finally {
      isLoading.value = false;
    }
  }
}
