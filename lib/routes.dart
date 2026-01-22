import 'package:flutter/material.dart';
import 'package:uni_terms/core/constants/My_routes.dart';
import 'package:uni_terms/view/screens/auth/login_page.dart';
import 'package:uni_terms/view/screens/auth/signup_page.dart';

Map<String, Widget Function(BuildContext)> My_routes = {
  AppRoutes.LoginPage: (context) => const LoginPage(),
  AppRoutes.SignupPage: (context) => const SignupPage(),
  //AppRoutes.onBoarding: (context) => const onBoarding(),
};
