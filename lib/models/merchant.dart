import 'package:credpal/generated/assets.gen.dart';
import 'package:flutter/material.dart';

class Merchant {
  final Widget image;
  final String name;

  Merchant({required this.image, required this.name});
}

final merchantList = [
  Merchant(image: Assets.images.justrite.image(), name: "Justrite"),
  Merchant(
    image: CircleAvatar(
      backgroundColor: Colors.black,
      child: Assets.images.orile.image(),
    ),
    name: "Orile Restaurant",
  ),
  Merchant(image: Assets.images.slot.image(), name: "Slot"),
  Merchant(image: Assets.images.pointek.image(), name: "Pointek"),
  Merchant(image: Assets.images.ogabasseyPng.image(), name: "Ogabassey"),
  Merchant(
    image: Container(
      decoration: BoxDecoration(
        color: Color(0xFFFE2B5E),
        shape: BoxShape.circle,
      ),
      child: Assets.images.casper.image(),
    ),
    name: "Cassper Stores",
  ),
  Merchant(image: Assets.images.dreamworks.image(), name: "Dreamworks"),
  Merchant(image: Assets.images.hubMart.image(), name: "Hubmart"),
  Merchant(image: Assets.images.justUsed.image(), name: "Just Used"),
  Merchant(image: Assets.images.justFones.image(), name: "Just Fones"),
];
