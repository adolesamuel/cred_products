import 'package:credpal/app_colors.dart';
import 'package:credpal/models/merchant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FeaturedMerchants extends StatelessWidget {
  const FeaturedMerchants({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Padding(
        padding: Constants.horizontalPadding,
        child: Column(
          children: [
            33.verticalSpace,

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Featured Merchants',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w900,
                    color: AppColors.black202,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'View all',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            37.verticalSpace,
            SizedBox(
              height: 500.h,
              child: GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                mainAxisSpacing: 24.h,
                crossAxisSpacing: 24.w,
                childAspectRatio: 0.65,
                primary: false,
                physics: NeverScrollableScrollPhysics(),
                padding: Constants.horizontalPadding,
                children: merchantList.map((merchant) {
                  return MerchantGridItem(merchant: merchant);
                }).toList(),
              ),
            ),
            20.verticalSpace,
          ],
        ),
      ),
    );
  }
}

class MerchantGridItem extends StatelessWidget {
  final Merchant merchant;
  const MerchantGridItem({super.key, required this.merchant});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: SizedBox(
        width: 130.w,
        height: 100.h,
        child: Column(
          children: [
            SizedBox(height: 60, width: 60, child: merchant.image),
            4.verticalSpace,
            Text(
              merchant.name,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 12.sp,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
