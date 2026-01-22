import 'package:flutter/material.dart';

import '../../../core/constants/my_font_sizes.dart';
import '../../../core/constants/my_fonts.dart';

class MyTextFormField extends StatelessWidget {
  final String hintText;
  final String labeltext;
  final IconData iconData;
  final TextInputType keyboardType;

  const MyTextFormField({
    super.key,
    required this.hintText,
    required this.labeltext,
    required this.keyboardType,
    required this.iconData,
  });
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          fontFamily: MyFonts.primary,
          fontSize: MyFontSizes.size14,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 30),
        label: Container(
          margin: const EdgeInsets.symmetric(horizontal: 9),
          child: Text(labeltext),
        ),
        suffixIcon: Icon(iconData),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}

// style: Theme.of(context).textTheme.bodyMedium!.copyWith(
// fontFamily: MyFonts.primary,
// fontSize: MyFontSizes.size14,
// fontWeight: FontWeight.w400,
// ),
