import 'package:flutter/material.dart';

import 'product_availability.dart';
import 'product_price.dart';
import 'product_description.dart';
import 'product_features.dart';

class ProductInfoSection extends StatelessWidget {
  const ProductInfoSection({
    super.key,
    required this.item,
  });

  final dynamic item;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      transform: Matrix4.translationValues(0, -20, 0),
      padding: const EdgeInsets.fromLTRB(20, 27, 20, 35),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ProductAvailability(),
          const SizedBox(height: 17),
          Text(
            item.itemsName ?? "اسم المنتج",
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: Color(0xFF242235),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          ProductPrice(price: item.itemsPrice ?? ''),
          const SizedBox(height: 23),
          Divider(
            color: Colors.grey.shade100,
            thickness: 1.3,
          ),
          const SizedBox(height: 20),
          ProductDescription(
            description: item.itemsDesc ??
                "لا يوجد وصف متاح لهذا المنتج حالياً.",
          ),
          const SizedBox(height: 25),
          const ProductFeatures(),
        ],
      ),
    );
  }
}
