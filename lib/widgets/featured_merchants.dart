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
            Wrap(
              spacing: 40.w,
              runSpacing: 30.h,
              children: merchantList.map((merchant) {
                return MerchantGridItem(merchant: merchant);
              }).toList(),
            ),
            100.verticalSpace,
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
        width: 100.w,
        child: Column(
          children: [
            merchant.image,
            4.verticalSpace,
            Text(
              merchant.name,
              maxLines: 1,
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
