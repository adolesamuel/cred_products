import 'package:credpal/generated/fonts.gen.dart';
import 'package:credpal/widgets/dashboard_appbar.dart';
import 'package:credpal/widgets/featured_merchants.dart';
import 'package:credpal/widgets/products_widget.dart';
import 'package:credpal/widgets/search_widget.dart';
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
            fontFamily: FontFamily.avenir,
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
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DashboardAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
          SearchWidget(),
          Expanded(
            child: ListView(
              children: [
                // Products Grid
                ProductsWidget(),
                // Featured Merchants
                FeaturedMerchants(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
