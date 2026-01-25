import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uni_terms/core/constants/my_colors.dart';
import 'package:uni_terms/core/constants/my_font_sizes.dart';
import 'package:uni_terms/core/constants/my_spacing.dart';
import 'package:uni_terms/view/widgets/fields/my_text_form_field.dart';

import '../../../controller/signup_controller.dart';
import '../../../core/constants/CostomButtomAuth.dart';
import '../../../core/constants/CostomText_S_L_in.dart';
import '../../../core/constants/my_fonts.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    SignupControllerImp controller = Get.put(SignupControllerImp());

    return Scaffold(
      body: ListView(
        padding: MySpacing.screenPadding,
        children: [
          const SizedBox(height: MySpacing.gap60),

          Text(
            "Join With Us",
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
            "Access a library of 4,000+ terms",
            textAlign: TextAlign.left,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontSize: MyFontSizes.size16,
              fontFamily: MyFonts.primary,
              color: MyColors.primaryColor,
            ),
          ),

          const SizedBox(height: MySpacing.gap50),
          MyTextFormField(
            hintText: "First Name",
            labeltext: "First Name",
            iconData: Icons.person,
            keyboardType: TextInputType.name,
          ),

          const SizedBox(height: MySpacing.gap18),
          MyTextFormField(
            hintText: "Last Name",
            labeltext: "Last Name",
            iconData: Icons.person_2,
            keyboardType: TextInputType.name,
          ),
          const SizedBox(height: MySpacing.gap18),
          MyTextFormField(
            hintText: "Email",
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

          const SizedBox(height: MySpacing.gap24),
          CostomButtomAuth(text: "Log In", onPressed: () {}),

          const SizedBox(height: MySpacing.gap50),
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

          const SizedBox(height: MySpacing.gap14),
          CostomText_S_L_in(
            SingUpText: 'Sign in',
            ontap: () {
              controller.ToLogIn();
            },
          ),
        ],
      ),
    );
  }
}
