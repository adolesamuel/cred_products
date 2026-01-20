import 'package:credpal/app_colors.dart';
import 'package:credpal/generated/assets.gen.dart';
import 'package:flutter/material.dart';

class Product {
  final Widget image;
  final String name;
  final int price;
  final int previousPrice;
  final Widget seller;

  Product({
    required this.image,
    required this.name,
    required this.price,
    required this.previousPrice,
    required this.seller,
  });
}

final productList = [
  Product(
    image: Assets.images.nokiaG20.image(),
    name: 'Nokia G20',
    price: 39780,
    previousPrice: 88000,
    seller: Column(
      children: [
        Text(
          'Pay',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.blue949,
          ),
        ),
        Text(
          '40%',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
          ),
        ),
      ],
    ),
  ),
  Product(
    image: Assets.images.ankerSoundcore.image(),
    name: 'Anker Soundcore.....',
    price: 39780,
    previousPrice: 88000,
    seller: Assets.images.okayFones.svg(),
  ),
  Product(
    image: Assets.images.iphoneXr.image(),
    name: 'iPhone XS Max 4GB......',
    price: 295999,
    previousPrice: 315000,
    seller: Assets.images.ogabasseySvg.svg(),
  ),

  Product(
    image: Assets.images.iphone12.image(),
    name: 'iPhone 12 Pro',
    price: 490500,
    previousPrice: 515000,
    seller: Assets.images.imageStores.svg(),
  ),
];
