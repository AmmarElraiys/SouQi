import 'package:ecommerce_app/core/constant/color.dart';
import 'package:flutter/material.dart';

class ProductPrice extends StatelessWidget {
  const ProductPrice({
    super.key,
    required this.price,
  });

  final dynamic price;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "$price",
          style: TextStyle(
            fontSize: 29,
            fontWeight: FontWeight.w900,
            color: AppColor.primary,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          "\$",
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: AppColor.primary,
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.all(11),
          decoration: BoxDecoration(
            color: const Color(0xFFF3F0FF),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            Icons.shopping_bag_outlined,
            color: AppColor.primary,
            size: 24,
          ),
        ),
      ],
    );
  }
}
