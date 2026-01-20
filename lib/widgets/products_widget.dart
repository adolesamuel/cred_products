import 'package:credpal/app_colors.dart';
import 'package:credpal/models/products.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class ProductsWidget extends StatelessWidget {
  const ProductsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final products = productList;
    return Container(
      height: 405,
      color: AppColors.blueF1F,
      padding: EdgeInsets.symmetric(vertical: 16.w),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        mainAxisSpacing: 24.h,
        crossAxisSpacing: 24.w,
        childAspectRatio: 0.99,
        padding: Constants.horizontalPadding,
        children: [
          for (int i = 0; i < 5; i++) ...products,
        ].map((product) => ProductGridItem(product: product)).toList(),
      ),
    );
  }
}

class ProductGridItem extends StatelessWidget {
  final Product product;
  const ProductGridItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.currency(
      locale: 'en_NG',
      symbol: '₦',
      decimalDigits: 0,
    );
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16.r),
      shadowColor: Colors.grey.withO(0.1),
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: () {},
        child: Container(
          height: 174.h,
          width: 161.w,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image
              Expanded(
                child: Stack(
                  children: [
                    Center(child: SizedBox(child: product.image)),

                    Positioned(
                      top: 8.h,
                      left: 8.w,
                      child: Container(
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withO(0.25),
                              spreadRadius: 0,
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 28.r,
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: FittedBox(child: product.seller),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Product Details
              Padding(
                padding: EdgeInsets.all(10.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    8.verticalSpace,
                    Row(
                      children: [
                        Text(
                          currencyFormatter.format(product.price),
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                        8.horizontalSpace,
                        Text(
                          currencyFormatter.format(product.previousPrice),
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.blueB3B,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.lineThrough,
                            decorationColor: AppColors.blueB3B,
                            decorationThickness: 1,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
