import 'package:flutter/material.dart';

class ProductAvailability extends StatelessWidget {
  const ProductAvailability({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF8F0),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle_rounded,
            size: 16,
            color: Color(0xFF23A36B),
          ),
          SizedBox(width: 6),
          Text(
            "متوفر الآن",
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF23A36B),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
