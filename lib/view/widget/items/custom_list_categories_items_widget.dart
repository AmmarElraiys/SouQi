import 'package:ecommerce_app/controller/items_controller.dart';
import 'package:ecommerce_app/core/constant/color.dart';
import 'package:ecommerce_app/core/functions/translate_database.dart';
import 'package:ecommerce_app/data/model/categories_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomListCategoriesItemsWidget extends GetView<ItemsControllerImp> {
  const CustomListCategoriesItemsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ItemsControllerImp());
    return Container(
      padding: EdgeInsets.only(top: 20),
      height: 105,
      child: ListView.builder(
        itemCount: controller.categories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return CategoryCardItemsModel(
            i: index,
            categoriesModel: CategoriesModel.fromJson(
              controller.categories[index],
            ),
          );
        },
      ),
    );
  }
}

class CategoryCardItemsModel extends GetView<ItemsControllerImp> {
  final CategoriesModel categoriesModel;
  final int? i;

  const CategoryCardItemsModel({
    super.key,
    required this.categoriesModel,
    required this.i,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ItemsControllerImp>(
      builder: (controller) {
        final bool isSelected = controller.selectedcat == i;

        return InkWell(
          onTap: () {
            controller.changeCat(i!, categoriesModel.categoriesId!.toString());
          },
          borderRadius: BorderRadius.circular(14),
          child: Container(
            width: 90,
            margin: const EdgeInsets.only(left: 10),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColor.primary.withOpacity(0.08)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(14),
              border: Border(
                bottom: BorderSide(
                  width: 3,
                  color: isSelected ? AppColor.primary : Colors.transparent,
                ),
              ),
            ),
            child: Center(
              child: Text(
                translateDatabase(
                  categoriesModel.categoriesNameAr,
                  categoriesModel.categoriesName,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isSelected ? 20 : 16,
                  color: isSelected ? AppColor.primary : AppColor.black,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
