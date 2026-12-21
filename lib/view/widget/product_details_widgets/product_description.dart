import 'package:ecommerce_app/core/constant/color.dart';
import 'package:flutter/material.dart';

import 'section_title.dart';

class ProductDescription extends StatefulWidget {
  const ProductDescription({super.key, required this.description});

  final String description;

  @override
  State<ProductDescription> createState() => _ProductDescriptionState();
}

class _ProductDescriptionState extends State<ProductDescription> {
  bool showFullDescription = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: "تفاصيل المنتج"),
        const SizedBox(height: 13),
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 250),
          crossFadeState: showFullDescription
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          firstChild: _descriptionText(
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          secondChild: _descriptionText(),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () {
            setState(() {
              showFullDescription = !showFullDescription;
            });
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                showFullDescription ? "عرض أقل" : "عرض المزيد",
                style: TextStyle(
                  color: AppColor.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 5),
              Icon(
                showFullDescription
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                color: AppColor.primary,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _descriptionText({int? maxLines, TextOverflow? overflow}) {
    return SizedBox(
      width: double.infinity,
      child: Text(
        widget.description,
        maxLines: maxLines,
        overflow: overflow,
        style: TextStyle(
          fontSize: 15,
          height: 1.9,
          color: Colors.grey.shade600,
        ),
      ),
    );
  }
}
