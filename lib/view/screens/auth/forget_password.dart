import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uni_terms/controller/login_controller.dart';
import 'package:uni_terms/core/constants/my_colors.dart';
import 'package:uni_terms/core/constants/my_font_sizes.dart';
import 'package:uni_terms/core/constants/my_spacing.dart';
import 'package:uni_terms/view/widgets/fields/my_text_form_field.dart';

import '../../../core/constants/CostomButtomAuth.dart';
import '../../../core/constants/CostomText_S_L_in.dart';
import '../../../core/constants/my_fonts.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    LoginControllerImp controller = Get.put(LoginControllerImp());

    return Scaffold(
      body: ListView(
        padding: MySpacing.screenPadding,
        children: [
          const SizedBox(height: MySpacing.gap60),

          Text(
            "Welcome back!",
            textAlign: TextAlign.left,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontFamily: MyFonts.primary,
              fontSize: MyFontSizes.size30,
              fontWeight: FontWeight.bold,
              color: MyColors.primaryColor,
            ),
          ),

          const SizedBox(height: MySpacing.gap6),
          Text(
            "Sign up and keep learning",
            textAlign: TextAlign.left,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontSize: MyFontSizes.size16,
              fontFamily: MyFonts.primary,
              color: MyColors.primaryColor,
            ),
          ),

          const SizedBox(height: MySpacing.gap50),
          MyTextFormField(
            hintText: "Email Address",
            labeltext: "Email",
            iconData: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
          ),

          const SizedBox(height: MySpacing.gap18),
          MyTextFormField(
            hintText: "Password",
            labeltext: "Password",
            iconData: Icons.lock_outline,
            keyboardType: TextInputType.emailAddress,
          ),

          const SizedBox(height: MySpacing.gap10),
          Text("Forget Password", textAlign: TextAlign.start),
          const SizedBox(height: MySpacing.gap24),
          CostomButtomAuth(text: "Log In", onPressed: () {}),

          const SizedBox(height: MySpacing.gap40),
          Text(
            "OR",
            textAlign: TextAlign.center,
            style: TextStyle(color: MyColors.secondaryColor),
          ),

          const SizedBox(height: MySpacing.gap18),
          CostomButtomAuthGoogle(
            text2: "Continue With Google",
            onPressed2: () {},
          ),

          const SizedBox(height: MySpacing.gap26),
          CostomText_S_L_in(
            SingUpText: 'Join Us',
            ontap: () {
              controller.ToSignUp();
            },
          ),
        ],
      ),
    );
  }
}
