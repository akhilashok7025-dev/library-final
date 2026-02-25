import 'package:get/get.dart';

class MainController extends GetxController {
  final count = 0.obs;
  
  // Tab Index for Bottom Navigation
  final currentIndex = 0.obs;

  void changeTabIndex(int index) {
    currentIndex.value = index;
  }
}
