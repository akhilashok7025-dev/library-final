import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../controllers/main_controller.dart';
import '../../search/controllers/search_controller.dart';
import '../../profile/controllers/profile_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(),
    );
    Get.lazyPut<MainController>(
      () => MainController(),
    );
    Get.lazyPut<SearchController>(
      () => SearchController(),
    );
    Get.lazyPut<ProfileController>(
      () => ProfileController(),
    );
  }
}
