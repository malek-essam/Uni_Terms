import 'package:get/get.dart';
import 'package:uni_terms/core/constants/My_routes.dart';

abstract class LoginController extends GetxController {
  login();
  ToSignUp();
}

class LoginControllerImp extends LoginController {
  @override
  login() {}

  @override
  ToSignUp() {
    Get.toNamed(AppRoutes.LoginPage);
  }
}
