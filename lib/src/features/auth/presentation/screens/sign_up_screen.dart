import 'package:coffee/src/core/const/colors/app_colors.dart';
import 'package:coffee/src/core/utils/snackbar_service.dart';
import 'package:coffee/src/core/widgets/text_field_widget.dart';
import 'package:coffee/src/core/widgets/textfiled.dart';
import 'package:coffee/src/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:coffee/src/features/auth/presentation/screens/verification_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final accountController = TextEditingController();
  final numberController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  void dispose() {
    accountController.dispose();
    numberController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: BlocConsumer<AuthCubit, AuthState>(
        builder: (context, state) {
          return SingleChildScrollView(
            child: SafeArea(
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
                      'Sign up ',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: AppColors.darkTextColor,
                      ),
                    ),
                    SizedBox(height: 24),
                    Text(
                      'Create an account here',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppColors.grey,
                      ),
                    ),
                    SizedBox(height: 46),
                    TextFromFieldWidget(
                      text: 'Create an account here',
                      icon: 'assets/icons/profile.svg',
                      controller: accountController,
                    ),

                    SizedBox(height: 36),
                    TextFromFieldWidget(
                      text: 'Mobile Number',
                      icon: 'assets/icons/smartphone.svg',
                      controller: numberController,
                    ),

                    SizedBox(height: 36),
                    TextFromFieldWidget(
                      text: 'Email address',
                      icon: 'assets/icons/message.svg',
                      controller: emailController,
                    ),

                    SizedBox(height: 36),
                    PasswordField(
                      text: 'Password',
                      controller: passwordController,
                      icon: 'assets/icons/lock.svg',
                    ),

                    SizedBox(height: 27),
                    Center(
                      child: Text(
                        'By signing up you agree with our Terms of Use',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    SizedBox(height: 35),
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
                              context.read<AuthCubit>().register(
                                    userName: accountController.text,
                                    email: emailController.text,
                                    password: passwordController.text,
                                  );
                            },
                            child: SvgPicture.asset('assets/icons/right.svg'),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 90),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Already a member?',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: AppColors.grey,
                          ),
                        ),
                        SizedBox(width: 3),
                        GestureDetector(
                          onTap: () => Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignUpScreen(),
                            ),
                            (_) => false,
                          ),
                          child: Text(
                            'Sign in',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        listener: (context, state) {
          if (state is AuthSuccessState) {
            SnackbarService.instance.showSuccess(context, 'Muvaffaqiyatli');
            final email = emailController.text;
            accountController.clear();
            emailController.clear();
            passwordController.clear();
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => VerificationScreen(email: email),
              ),
            );
          } else if (state is AuthErrorState) {
            SnackbarService.instance.showError(context, 'Error');
            accountController.clear();
            emailController.clear();
            passwordController.clear();
            
          }
        },
      ),
    );
  }
}
