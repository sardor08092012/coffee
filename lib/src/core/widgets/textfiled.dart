import 'package:coffee/src/core/const/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class TextFromFieldWidget extends StatelessWidget {
  const TextFromFieldWidget({
    super.key,
    required this.text,
    this.controller,
    required this.icon,
  });
  final TextEditingController? controller;
  final String text;
  final String icon;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: const EdgeInsets.all(14.0),
          child: SvgPicture.asset(icon),
        ),
         enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.grey, width: 2),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary, width: 2),
        ),
        hintText: text,
        hintStyle: GoogleFonts.poppins(fontSize: 12, color: AppColors.grey),
      ),
    );
  }
}
