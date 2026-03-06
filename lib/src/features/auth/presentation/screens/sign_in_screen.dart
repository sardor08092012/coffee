import 'package:coffee/src/core/const/colors/app_colors.dart';
import 'package:coffee/src/core/utils/snackbar_service.dart';
import 'package:coffee/src/core/widgets/text_field_widget.dart';
import 'package:coffee/src/core/widgets/textfiled.dart';
import 'package:coffee/src/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:coffee/src/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:coffee/src/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:coffee/src/features/splash/screens/loading_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  void dispose() {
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
                      'Sign in',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: AppColors.darkTextColor,
                      ),
                    ),
                    SizedBox(height: 24),
                    Text(
                      'Welcome back',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppColors.grey,
                      ),
                    ),
                    SizedBox(height: 46),
                    TextFromFieldWidget(
                      text: 'User Name',
                      controller: emailController,
                      icon: 'assets/icons/message.svg',
                    ),

                    SizedBox(height: 36),
                    PasswordField(
                      text: 'Password',
                      controller: passwordController,
                      icon: 'assets/icons/lock.svg',
                    ),

                    SizedBox(height: 27),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ForgotPasswordScreen(),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Forgot Password?',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 120),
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
                              context.read<AuthCubit>().login(
                                userName: emailController.text,
                                password: passwordController.text,
                              );
                              emailController.clear();
                              passwordController.clear();
                            },
                            child: SvgPicture.asset('assets/icons/right.svg'),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 150),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'New member?',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: AppColors.grey,
                          ),
                        ),
                        SizedBox(width: 3),
                        GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignUpScreen(),
                            ),
                          ),
                          child: Text(
                            'Sign up',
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
            SnackbarService.instance.showSuccess(context, 'Tasdiqlash muvaffaqiyatli');
           
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) =>LoadingScreen()),
            );
          } else if (state is AuthErrorState) {
            SnackbarService.instance.showError(context, state.errorText);
          }
        },
      ),
    );
  }
}
