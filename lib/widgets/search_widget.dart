import 'package:credpal/app_colors.dart';
import 'package:credpal/generated/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      color: Colors.white,
      child: Padding(
        padding: Constants.horizontalPadding,
        child: Column(
          children: [
            18.verticalSpace,
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 44.h,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      decoration: BoxDecoration(
                        color: AppColors.blueF1F,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.blueF1F,
                          hintText: 'Search for products or stores',
                          hintStyle: TextStyle(
                            color: AppColors.blue949,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.r),
                            borderSide: BorderSide.none,
                          ),
                          prefixIconConstraints: BoxConstraints(
                            minHeight: 18.h,
                            minWidth: 18.w,
                          ),
                          prefixIcon: SizedBox(
                            height: 18.h,
                            width: 18.w,
                            child: Assets.icons.search.svg(
                              fit: BoxFit.scaleDown,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                20.horizontalSpace,
                Material(
                  color: AppColors.blueF45,
                  borderRadius: BorderRadius.circular(10.r),
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(10.r),
                    child: SizedBox(
                      height: 45,
                      width: 45,
                      child: Assets.icons.scan.svg(fit: BoxFit.scaleDown),
                    ),
                  ),
                ),
              ],
            ),
            24.verticalSpace,
          ],
        ),
      ),
    );
  }
}
