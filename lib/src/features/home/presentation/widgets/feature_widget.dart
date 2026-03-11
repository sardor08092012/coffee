import 'package:coffee/src/core/const/colors/app_colors.dart';
import 'package:coffee/src/features/home/presentation/cubit/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class FeatureWidget extends StatelessWidget {
  const FeatureWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.status == HomeStatus.loading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        } else if (state.status == HomeStatus.loaded) {
          return SizedBox(
            width: double.infinity,
            height: 280,
            child: ListView.builder(
              padding: const EdgeInsets.only(left: 24),
              itemCount: state.productModel?.length ?? 0,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/detail'),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Container(
                      width: 288,
                      height: 248,
                      decoration: BoxDecoration(),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  state.productModel?[index].images
                                          ?.first.image ??
                                      '',
                                  width: double.infinity,
                                  height: 190,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                top: 12,
                                right: 12,
                                child: SvgPicture.asset(
                                  'assets/icons/likeWhiteB.svg',
                                ),
                              ),
                              Positioned(
                                bottom: 12,
                                left: 12,
                                child: Container(
                                  height: 24,
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(
                                      8,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '${state.productModel?[index].price ?? 0} sum/kun',
                                        style: GoogleFonts.inter(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          ListTile(
                            title: Text(
                              state.productModel?[index].name ?? 'No name',
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/icons/location.svg',
                                ),
                                SizedBox(width: 8),
                                Text(
                                  state.productModel?[index].description ??
                                      '',
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.darkGrey,
                                  ),
                                ),
                              ],
                            ),
                            trailing: Container(
                              width: 54,
                              height: 24,
                              decoration: BoxDecoration(
                                color: Color(0XFFFEFCE8),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/star.svg',
                                  ),
                                  Text(
                                    '0.0',
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0XFFA16207),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        } else if (state.status == HomeStatus.error) {
          return Center(
            child: Text(state.errorText ?? 'Something went wrong'),
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
