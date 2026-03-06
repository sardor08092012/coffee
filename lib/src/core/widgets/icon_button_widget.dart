import 'package:coffee/src/core/const/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class IconButtonWidget extends StatelessWidget {
  const IconButtonWidget({super.key, this.function});
  final Function? function;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(AppColors.primary),
        fixedSize: WidgetStatePropertyAll(Size(64, 64)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(90)),
        ),
      ),
      onPressed: () {
        function ??  Container(color: AppColors.primary,);
      },
      child: SvgPicture.asset('assets/icons/right.svg'),
    );
  }
}
