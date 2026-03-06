import 'package:coffee/src/core/const/colors/app_colors.dart';
import 'package:coffee/src/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:coffee/src/features/splash/screens/loading_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              children: [_buildPage(), _buildPage(), _buildPage()],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              3,
              (index) => AnimatedContainer(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentPage == index ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? AppColors.primary
                      : AppColors.grey,
                  borderRadius: BorderRadius.circular(4),
                ),
                duration: Duration(milliseconds: 500),
              ),
            ),
          ),
          SizedBox(height: 80),
          Padding(
            padding: const EdgeInsets.only(right: 47),
            child: Row(
              children: [
                Spacer(),
                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(AppColors.primary),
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
                        builder: (context) =>
                            GetStorage().read("accessToken") != null
                            ? LoadingScreen()
                            : SignInScreen(),
                      ),
                    );
                  },
                  child: SvgPicture.asset('assets/icons/right.svg'),
                ),
              ],
            ),
          ),
          SizedBox(height: 50),
        ],
      ),
    );
  }

  Widget _buildPage() {
    return Column(
      children: [
        SizedBox(height: 30),
        Container(
          width: double.infinity,
          height: 381,
          decoration: BoxDecoration(color: AppColors.primary),
          child: Column(
            children: [
              Stack(
                children: [
                  Center(child: Image.asset('assets/images/logo.png')),
                  Positioned(
                    right: 30,
                    bottom: 0,
                    child: Text(
                      'Magic Coffee',
                      style: GoogleFonts.reenieBeanie(
                        fontSize: 64,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 25),
        Text(
          'Feel yourself like\na barista!',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 28,
            color: AppColors.textColor,
            fontWeight: FontWeight.w400,
          ),
        ),

        SizedBox(height: 10),
        Text(
          'Magic coffee on order.',
          style: GoogleFonts.poppins(fontSize: 18, color: AppColors.grey),
        ),
      ],
    );
  }
}
