// ignore_for_file: non_constant_identifier_names, file_names

import 'package:delivery_app/core/Apis/ExceptionsHandle.dart';
import 'package:delivery_app/core/Apis/Network.dart';
import 'package:delivery_app/core/Apis/Urls.dart';
import 'package:delivery_app/core/constant/route.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

abstract class ProfilContoller extends GetxController{
  LogOut();
  ChengeLang();
  OldFatorasFunction();
  ProfilePhotoAndHistory();
}
class ProfilContollerImp extends ProfilContoller {
  RxString userProfileImage = ''.obs;
  RxString fullName = ''.obs; // المتغير الجديد للاسم الكامل
   RxString accountCreationDate = ''.obs; // متغير لتاريخ إنشاء الحساب

 @override  
Future<void> ProfilePhotoAndHistory() async {  
  try {  
    final response = await Network.postData(url: Urls.getImageUrl('me'));   
    if (response.statusCode == 200) {  
      final data = response.data['data'];  
      // تحقق إذا كانت البيانات تحتوي على المعلومات المطلوبة  
      if (data != null) {  
        String? imagePath = data['image']; // تأكد من وجود مفتاح الصورة  
        userProfileImage.value = imagePath != null && imagePath.isNotEmpty  
            ? Urls.getImageUrl(imagePath)  
            : ''; // إذا لم توجد صورة، القيمة فارغة  

        // هنا تحتاج إلى تخزين اسم المستخدم مثلاً  
        String firstName = data['first_name'] ?? '';
          String lastName = data['last_name'] ?? '';
          fullName.value = '$firstName $lastName'; // دمج الاسم الأول والأخير

          String creationDate = data['created_at'] ?? '';
          accountCreationDate.value = creationDate; // 
      }  
    } else {  
      Get.snackbar('Error', 'Failed to load profile');  
    }  
  } on DioException catch (e) {  
    final errorMessage = exceptionsHandle(error: e);  
    Get.snackbar('Error', errorMessage);  
  } catch (e) {  
    Get.snackbar('Error', 'An unexpected error occurred');  
  }  
}  
  @override
  Future<void> LogOut() async {
    try {
      final response = await Network.postData(url: Urls.logout); // استدعاء واجهة API
      if (response.statusCode == 200) {
        final data = response.data;
        if (data['successful'] == true) {
          Get.snackbar('Success', data['message']); // رسالة نجاح
          Get.offAllNamed(Approute.login); // إعادة توجيه المستخدم إلى صفحة تسجيل الدخول
        } else {
          Get.snackbar('Error', 'Logout failed');
        }
      } else {
        Get.snackbar('Error', 'Failed to logout');
      }
    } on DioException catch (e) {
      final errorMessage = exceptionsHandle(error: e);
      Get.snackbar('Error', errorMessage);
    } catch (e) {
      Get.snackbar('Error', 'An unexpected error occurred');
    }
  }
  @override
  ChengeLang() {}

  @override
  OldFatorasFunction() {
    Get.toNamed(Approute.oldFatoras);
  }
}

