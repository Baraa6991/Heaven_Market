import 'package:get/get_state_manager/src/simple/get_controllers.dart';

abstract class FavoriteController extends GetxController {
  FavAdd();
  FavShowAll();
  FavDelet();
}

class FavoritControllerImp extends FavoriteController {
  @override
  FavAdd() {}
  @override
  FavShowAll() {}
  @override
  FavDelet() {}
}
