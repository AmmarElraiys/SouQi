import 'package:ecommerce_app/controller/product_details_controller.dart';
import 'package:ecommerce_app/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class Subitemslist extends GetView<ProductDetailsControllerImp> {
  const Subitemslist({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "الاختيارات المتاحة",
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 20),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(controller.subitems.length, (index) {
              final subitem = controller.subitems[index];
              final bool isSelected = subitem['active'].toString() == '1';

              return GestureDetector(
                onTap: () {},
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsetsDirectional.only(end: 10),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColor.primary
                        : AppColor.primary.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected
                          ? AppColor.primary
                          : AppColor.primary.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Text(
                    subitem['name']?.toString() ?? "خيار ${index + 1}",
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppColor.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
