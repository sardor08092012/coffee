import 'dart:ui';

import 'package:coffee/src/core/const/colors/app_colors.dart';
import 'package:coffee/src/core/utils/color_print.dart';
import 'package:coffee/src/features/home/presentation/cubit/home_state.dart';
import 'package:coffee/src/features/home/presentation/screens/create_product_screen.dart';
import 'package:coffee/src/features/home/presentation/widgets/feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreenLight extends StatefulWidget {
  const HomeScreenLight({super.key});

  @override
  State<HomeScreenLight> createState() => _HomeScreenLightState();
}

class _HomeScreenLightState extends State<HomeScreenLight> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> categories = [
      {'icon': 'assets/icons/all.svg', 'label': 'All'},
      {'icon': 'assets/icons/stays.svg', 'label': 'Stays'},
      {'icon': 'assets/icons/car.svg', 'label': 'Cars'},
      {'icon': 'assets/icons/tools.svg', 'label': 'Tools'},
      {'icon': 'assets/icons/photo.svg', 'label': 'Photo'},
    ];
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () async {
          final created = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const CreateProductScreen(),
            ),
          );
          if (created == true) {
            printColor(
              '[HOME] Refreshing products after create',
              'yellow',
            );
            context.read<HomeCubit>().getProducts();
          }
        },
        child: const Icon(Icons.add),
      ),
      body: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {
          if (state.status == HomeStatus.loading) {
            printColor(
              '[HOME] Loading products from cubit...',
              'yellow',
            );
          } else if (state.status == HomeStatus.loaded) {
            printColor(
              '[HOME] Products loaded: ${state.productModel?.length ?? 0}',
              'green',
            );
          } else if (state.status == HomeStatus.error) {
            printColor(
              '[HOME] Error while loading products: ${state.errorText}',
              'red',
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.only(top: 24),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: GestureDetector(
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage(
                              'https://wallpapers.com/images/hd/cool-profile-picture-ld8f4n1qemczkrig.jpg',
                            ),
                          ),
                          title: Text(
                            'Good morning,',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.darkGrey,
                            ),
                          ),
                          subtitle: Text(
                            'Hello, Alex',
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          trailing: Container(
                            decoration: BoxDecoration(),
                            width: 40,
                            height: 40,
                            child: Icon(Icons.notifications_none),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          SvgPicture.asset('assets/icons/location.svg',
                              width: 20),
                          SizedBox(width: 8),
                          Text(
                            'San Francisco, CA',
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(width: 8),
                          SvgPicture.asset('assets/icons/bottom.svg',
                              width: 16),
                        ],
                      ),
                    ),
                    SizedBox(height: 26),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 282,
                            height: 62,
                            child: TextField(
                              decoration: InputDecoration(
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: AppColors.darkGrey,
                                ),
                                hintText:
                                    'Search for anything to rent...',
                                hintStyle: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.darkGrey,
                                ),
                                fillColor: AppColors.darkWhite,
                                filled: true,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 12),
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withAlpha(50),
                                  blurRadius: 20,
                                  offset: Offset(0, 10),
                                  spreadRadius: 0,
                                ),
                                BoxShadow(
                                  color: Colors.black.withAlpha(50),
                                  blurRadius: 10,
                                  offset: Offset(0, 5),
                                  spreadRadius: -5,
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.asset('assets/icons/more.svg'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24),
                    Container(
                      height: 128,
                      width: double.infinity,
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        physics: AlwaysScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          bool isSelected = selectedIndex == index;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            child: Container(
                              margin: EdgeInsets.only(right: 16),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 56,
                                    height: 56,
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? AppColors.primary
                                          : AppColors.darkWhite,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: SvgPicture.asset(
                                        categories[index]['icon'],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    categories[index]['label'],
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      color: isSelected
                                          ? AppColors.primary
                                          : null,
                                      fontWeight: isSelected
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 32),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          Text(
                            'Featured Rentals',
                            style: GoogleFonts.inter(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Spacer(),
                          Text(
                            'See all',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    FeatureWidget(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

