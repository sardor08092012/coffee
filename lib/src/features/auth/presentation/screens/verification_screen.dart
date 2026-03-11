import 'dart:async';

import 'package:coffee/src/core/const/colors/app_colors.dart';
import 'package:coffee/src/core/utils/formater_time.dart';
import 'package:coffee/src/core/utils/snackbar_service.dart';
import 'package:coffee/src/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:coffee/src/features/home/presentation/screens/home_screen_light.dart';
import 'package:coffee/src/features/splash/screens/loading_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';

class VerificationScreen extends StatefulWidget {
  final String email;

  const VerificationScreen({
    super.key,
    required this.email,
  });

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  late Timer timer;
  int seconds = 30;
  String _code = '';

  @override
  void initState() {
    timer = Timer.periodic(const Duration(seconds: 1), (value) {
      if (seconds == 0) {
        timer.cancel();
      } else {
        seconds--;
      }
      setState(() {});
    });
    super.initState();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthSuccessState) {
              SnackbarService.instance
                  .showSuccess(context, 'Tasdiqlash muvaffaqiyatli');
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const HomeScreenLight(),
                ),
                (_) => false,
              );
            } else if (state is AuthErrorState) {
              SnackbarService.instance.showError(
                context,
                state.errorText,
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.only(top: 21, left: 41, right: 41),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset('assets/icons/left.svg'),
                  const SizedBox(height: 46),
                  Text(
                    'Verification',
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Enter the OTP code we sent you',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColors.grey,
                    ),
                  ),
                  const SizedBox(height: 43),
                  Center(
                    child: Column(
                      children: [
                        Pinput(
                          length: 6,
                          
                          onChanged: (value) => _code = value,
                          errorPinTheme: PinTheme(
                            padding: const EdgeInsets.only(right: 24),
                            width: 48,
                            height: 61,
                            decoration: BoxDecoration(
                              color: const Color(0XFFF7F8FB),
                              border: Border.all(color: Colors.red),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          focusedPinTheme: PinTheme(
                            padding: const EdgeInsets.only(right: 24),
                            width: 48,
                            height: 61,
                            decoration: BoxDecoration(
                              color: const Color(0XFFF7F8FB),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          submittedPinTheme: PinTheme(
                            padding: const EdgeInsets.only(right: 24),
                            width: 48,
                            height: 61,
                            decoration: BoxDecoration(
                              color: const Color(0XFFF7F8FB),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        const SizedBox(height: 43),
                        Text(
                          'Resend in ${formatTime(seconds)}',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: AppColors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 53),
                  Padding(
                    padding: const EdgeInsets.only(right: 47),
                    child: Row(
                      children: [
                        const Spacer(),
                        ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor:
                                WidgetStatePropertyAll(AppColors.primary),
                            fixedSize:
                                const WidgetStatePropertyAll(Size(64, 64)),
                            shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(90),
                              ),
                            ),
                          ),
                          onPressed: () {
                            if (_code.length == 6) {
                              context.read<AuthCubit>().confirmCode(
                                    email: widget.email,
                                    code: _code,
                                  );
                            } else {
                              SnackbarService.instance.showError(
                                context,
                                'Iltimos, 4 xonali kod kiriting',
                              );
                            }
                          },
                          child: SvgPicture.asset('assets/icons/right.svg'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}