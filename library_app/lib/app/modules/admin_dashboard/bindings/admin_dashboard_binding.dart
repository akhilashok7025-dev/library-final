import 'package:get/get.dart';

import '../controllers/admin_dashboard_controller.dart';
import '../controllers/book_controller.dart';
import '../controllers/member_controller.dart';
import '../controllers/circulation_controller.dart';

class AdminDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminDashboardController>(
      () => AdminDashboardController(),
    );
     Get.lazyPut<BookController>(
      () => BookController(),
    );
    Get.lazyPut<MemberController>(
      () => MemberController(),
    );
     Get.lazyPut<CirculationController>(
      () => CirculationController(),
    );
  }
}
