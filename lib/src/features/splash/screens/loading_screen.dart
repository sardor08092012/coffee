import 'package:coffee/src/core/const/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.network(
            'https://media.istockphoto.com/id/2157400287/photo/coffee-drink-and-old-on-wooden-desk.jpg?s=612x612&w=0&k=20&c=MnqFFBE0qc5oiDLAmQfkpwSjpRQX-Sqg-JofRRWdXGo=',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Positioned(
            child: Center(child: Image.asset('assets/images/logo.png')),
          ),

          Positioned(
            right: 30,
            bottom: 260,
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
    );
  }
}
