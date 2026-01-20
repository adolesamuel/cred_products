import 'package:credpal/widgets/dashboard_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 1107),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Credpal Shopping',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF274FED),
            ),
            scaffoldBackgroundColor: const Color(0xFFF5F5FF),
          ),
          home: const HomePage(),
        );
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = EdgeInsets.symmetric(horizontal: 16.w);
    return Scaffold(
      appBar: const DashboardAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section

              // Search Bar
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 12.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.search, color: Colors.grey, size: 24.sp),
                            SizedBox(width: 12.w),
                            Text(
                              'Search for products or stores',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(Icons.qr_code_scanner, size: 24.sp),
                    ),
                  ],
                ),
              ),

              // Products Grid
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 16.h,
                  crossAxisSpacing: 16.w,
                  childAspectRatio: 0.75,
                  children: [
                    _buildProductCard(
                      productName: 'Nokia G20',
                      price: '₦ 39,780',
                      oldPrice: '₦ 88,000',
                      badge: 'Pay\n40%',
                      imageUrl: '',
                    ),
                    _buildProductCard(
                      productName: 'iPhone XS Max 4GB..',
                      price: '₦ 295,999',
                      oldPrice: '₦ 315,000',
                      vendor: 'ogabassey',
                      imageUrl: '',
                    ),
                    _buildProductCard(
                      productName: 'Anker Soundcore..',
                      price: '₦ 39,780',
                      oldPrice: '₦ 88,000',
                      vendor: 'okayfones',
                      imageUrl: '',
                    ),
                    _buildProductCard(
                      productName: 'iPhone 12 Pro',
                      price: '₦ 490,500',
                      oldPrice: '₦ 515,000',
                      vendor: 'iMat Stores',
                      imageUrl: '',
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24.h),

              // Featured Merchants
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Featured Merchants',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      'View all',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xFF274FED),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16.h),

              // Merchants Grid
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 16.h,
                  crossAxisSpacing: 16.w,
                  children: [
                    _buildMerchantCard('Justrite', const Color(0xFF000080)),
                    _buildMerchantCard('Orile Restaurant', Colors.black),
                    _buildMerchantCard('Slot', const Color(0xFFE53935)),
                    _buildMerchantCard('Pointek', const Color(0xFF0288D1)),
                    _buildMerchantCard('ogabassey', Colors.white),
                    _buildMerchantCard(
                      'Casper Stores',
                      const Color(0xFFE91E63),
                    ),
                    _buildMerchantCard('Dreamworks', const Color(0xFF5E35B1)),
                    _buildMerchantCard('Hubmart', Colors.black),
                    _buildMerchantCard('Just Used', const Color(0xFF0288D1)),
                    _buildMerchantCard('Just fones', Colors.black),
                  ],
                ),
              ),

              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard({
    required String productName,
    required String price,
    required String oldPrice,
    String? badge,
    String? vendor,
    required String imageUrl,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          Expanded(
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(12.r),
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.phone_android,
                      size: 60.sp,
                      color: Colors.grey[400],
                    ),
                  ),
                ),
                if (badge != null)
                  Positioned(
                    top: 8.h,
                    left: 8.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF274FED),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        badge,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                if (vendor != null)
                  Positioned(
                    top: 8.h,
                    right: 8.w,
                    child: Container(
                      padding: EdgeInsets.all(4.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.store, size: 20.sp, color: Colors.grey),
                    ),
                  ),
              ],
            ),
          ),

          // Product Details
          Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  productName,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Text(
                      price,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF274FED),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      oldPrice,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMerchantCard(String name, Color color) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 70.w,
              height: 70.w,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey[200]!, width: 1),
              ),
              child: Center(
                child: Text(
                  name.substring(0, 1).toUpperCase(),
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: color == Colors.white ? Colors.black : Colors.white,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                width: 12.w,
                height: 12.w,
                decoration: const BoxDecoration(
                  color: Color(0xFF4CAF50),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        Text(
          name,
          style: TextStyle(fontSize: 11.sp, color: Colors.black87),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
