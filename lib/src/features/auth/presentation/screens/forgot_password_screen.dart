import 'package:coffee/src/core/const/colors/app_colors.dart';
import 'package:coffee/src/core/widgets/textfiled.dart';
import 'package:coffee/src/features/auth/presentation/screens/verification_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: 21, left: 41, right: 41),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: SvgPicture.asset('assets/icons/left.svg'),
              ),
              SizedBox(height: 40),
              Text(
                'Forgot Password?',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: AppColors.darkTextColor,
                ),
              ),
              SizedBox(height: 24),
              Text(
                'Enter your email address',
                style: GoogleFonts.poppins(fontSize: 14, color: AppColors.grey),
              ),
              SizedBox(height: 46),
              TextFromFieldWidget(text: 'Email address', icon: 'assets/icons/message.svg', controller: emailController,),
              

              SizedBox(height: 150),
              Padding(
                padding: const EdgeInsets.only(right: 47),
                child: Row(
                  children: [
                    Spacer(),
                    ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(
                          AppColors.primary,
                        ),
                        fixedSize: WidgetStatePropertyAll(Size(64, 64)),
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(90),
                          ),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => VerificationScreen(email: emailController.text),
                          ),
                        );
                      },
                      child: SvgPicture.asset('assets/icons/right.svg'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
