import 'package:credpal/generated/assets.gen.dart';
import 'package:flutter/material.dart';

class Merchant {
  final Widget image;
  final String name;

  Merchant({required this.image, required this.name});
}

final merchantList = [
  Merchant(image: Assets.images.justrite.svg(), name: "Justrite"),
  Merchant(image: Assets.images.orile.svg(), name: "Orile Restaurant"),
  Merchant(image: Assets.images.slot.svg(), name: "Slot"),
  Merchant(image: Assets.images.pointek.svg(), name: "Pointek"),
  Merchant(image: Assets.images.ogabasseyMerchant.svg(), name: "Ogabassey"),
  Merchant(image: Assets.images.cassper.svg(), name: "Cassper Stores"),
  Merchant(image: Assets.images.dreamworks.svg(), name: "Dreamworks"),
  Merchant(image: Assets.images.hubmart.svg(), name: "Hubmart"),
  Merchant(image: Assets.images.justUsed.svg(), name: "Just Used"),
  Merchant(image: Assets.images.justFones.svg(), name: "Just Fones"),
];
