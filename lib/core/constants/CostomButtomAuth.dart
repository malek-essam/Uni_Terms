// import 'package:flutter/material.dart';
//
// import 'my_colors.dart';
//
// class CostomButtomAuth extends StatelessWidget {
//   final String text;
//   final void Function()? onPressed;
//   const CostomButtomAuth({Key? key, required this.text, this.onPressed})
//     : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialButton(
//       padding: const EdgeInsets.symmetric(vertical: 15),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       onPressed: onPressed,
//       color: MyColors.secondaryColor,
//       textColor: Colors.white,
//       child: Text(text),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:uni_terms/core/constants/my_colors.dart';
import 'package:uni_terms/core/constants/my_font_sizes.dart';
import 'package:uni_terms/core/constants/my_fonts.dart';

class CostomButtomAuth extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CostomButtomAuth({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      //width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: MyColors.secondaryColor, // لون الزر
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20), // pill shape
          ),
          elevation: 0,
        ),
        child: Row(
          children: [
            Text(
              text,
              style: const TextStyle(
                fontFamily: MyFonts.primary, // الخط
                fontSize: MyFontSizes.size14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward, color: Colors.white),
          ],
        ),
      ),
    );
  }
}

class CostomButtomAuthGoogle extends StatelessWidget {
  final String text2;
  final VoidCallback onPressed2;

  const CostomButtomAuthGoogle({
    super.key,
    required this.text2,
    required this.onPressed2,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,

      //width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed2,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent, // لون الزر
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20), // pill shape
          ),
          elevation: 0,
        ),
        child: Row(
          children: [
            Text(
              text2,
              style: const TextStyle(
                fontFamily: MyFonts.primary, // الخط
                fontSize: MyFontSizes.size14,
                fontWeight: FontWeight.w500,
                color: MyColors.secondaryColor,
              ),
            ),
            const Spacer(),
            const Icon(Icons.wallet, color: Colors.red),
          ],
        ),
      ),
    );
  }
}
