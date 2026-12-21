import 'package:ecommerce_app/core/constant/color.dart';
import 'package:ecommerce_app/view/widget/product_details_widgets/subitemslist.dart';
import 'package:flutter/material.dart';

import 'section_title.dart';

class ProductFeatures extends StatelessWidget {
  const ProductFeatures({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Subitemslist(),
        SizedBox(height: 20),
        const SectionTitle(title: "مميزات التسوق"),
        const SizedBox(height: 17),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F1FF),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            children: [
              Expanded(
                child: _featureItem(
                  Icons.headset_mic_outlined,
                  "دعم فني",
                  "خدمة العملاء",
                ),
              ),
              _featureDivider(),
              Expanded(
                child: _featureItem(
                  Icons.security_outlined,
                  "تسوق آمن",
                  "تجربة موثوقة",
                ),
              ),
              _featureDivider(),
              Expanded(
                child: _featureItem(
                  Icons.local_shipping_outlined,
                  "توصيل",
                  "حسب المنطقة",
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _featureItem(IconData icon, String title, String subtitle) {
    return Column(
      children: [
        Icon(icon, size: 27, color: AppColor.primary),
        const SizedBox(height: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Color(0xFF343147),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Widget _featureDivider() {
    return Container(
      width: 1,
      height: 55,
      color: AppColor.primary.withOpacity(0.15),
    );
  }
}
