import 'package:get/get.dart';

import '../view/screens/auth/login_page.dart';

abstract class LoginController extends GetxController {
  login();
  ToSignUp();
}

class LoginControllerImp extends LoginController {
  @override
  login() {}

  @override
  ToSignUp() {
    Get.to(() => LoginPage());

    //Get.toNamed(AppRoutes.LoginPage);
  }
}
