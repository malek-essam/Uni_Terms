import 'package:get/get.dart';

import '../view/screens/auth/signup_page.dart';

abstract class SignupController extends GetxController {
  signup();
  ToLogIn();
}

class SignupControllerImp extends SignupController {
  @override
  signup() {}

  @override
  ToLogIn() {
    Get.to(() => SignupPage());

    //Get.toNamed(AppRoutes.LoginPage);
  }
}
