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

 @override  
Future<void> ProfilePhotoAndHistory() async {  
  try {  
    final response = await Network.postData(url: Urls.profile);   
    if (response.statusCode == 200) {  
      final data = response.data['data'];  
      // تحقق إذا كانت البيانات تحتوي على المعلومات المطلوبة  
      if (data != null) {  
        String? imagePath = data['image']; // تأكد من وجود مفتاح الصورة  
        userProfileImage.value = imagePath != null && imagePath.isNotEmpty  
            ? Urls.getImageUrl(imagePath)  
            : ''; // إذا لم توجد صورة، القيمة فارغة  

        // هنا تحتاج إلى تخزين اسم المستخدم مثلاً  
        String userName = data['name'] ?? "Unknown User"; // تأكد من وجود مفتاح "name"  
        print("User Name: $userName"); // يمكنك استخدامه في واجهة المستخدم  
        // تحديث حالة الواجهة لعرض الاسم إذا لزم الأمر  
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
  LogOut() {}

  @override
  ChengeLang() {}

  @override
  OldFatorasFunction() {
    Get.toNamed(Approute.oldFatoras);
  }
}

