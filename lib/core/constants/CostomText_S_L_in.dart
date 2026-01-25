import 'package:flutter/material.dart';
import 'package:uni_terms/core/constants/my_colors.dart';

class CostomText_S_L_in extends StatelessWidget {
  final String SingUpText;
  // final String LogeInText;

  final void Function() ontap;
  const CostomText_S_L_in({
    Key? key,
    required this.SingUpText,

    //required this.LogeInText,
    required this.ontap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text("Don't have an account? "),
        InkWell(
          onTap: ontap,
          child: Text(
            SingUpText,
            style: TextStyle(
              color: MyColors.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
