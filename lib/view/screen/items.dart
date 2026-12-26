import 'package:ecommerce_app/controller/favorite_controller.dart';
import 'package:ecommerce_app/controller/items_controller.dart';
import 'package:ecommerce_app/core/class/handlingdataview.dart';
import 'package:ecommerce_app/data/model/items_model.dart';
import 'package:ecommerce_app/view/widget/home/custom_search_home_widget.dart';
import 'package:ecommerce_app/view/widget/home/customappbarhome_widget.dart';
import 'package:ecommerce_app/view/widget/items/custom_list_categories_items_widget.dart';
import 'package:ecommerce_app/view/widget/items/custom_list_items_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Items extends StatelessWidget {
  const Items({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ItemsControllerImp());
    FavoriteController controllerFavorite = Get.put(FavoriteController());
    return Scaffold(
      body: GetBuilder<ItemsControllerImp>(
        builder: (controller) => SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(15),
            children: [
              CustomappbarhomeWidget(title: '83'.tr, text: '84'.tr),
              const SizedBox(height: 12),

              // شريط البحث
              CustomSearchHomeWidget(title: '85'.tr, onPressedSearch: () {}),
              const SizedBox(height: 14),
              CustomListCategoriesItemsWidget(),
              const SizedBox(height: 14),
              Handlingdataview(
                statusRequest: controller.statusRequest,
                widget: GridView.builder(
                  itemCount: controller
                      .data
                      .length, // غيّرها لاحقاً إلى controller.itemsList.length
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.68,
                  ),
                  itemBuilder: (BuildContext context, index) {
                    final item = controller.data[index];

                    final String itemId = item['items_id'].toString();

                    final int favoriteValue =
                        int.tryParse(item['favorite'].toString()) ?? 0;

                    controllerFavorite.setFavorite(itemId, favoriteValue);

                    return CustomListItemsWidget(
                      itemsModel: ItemsModel.fromJson(item),
                    );
                  },
                ),
              ), // شريط الأقسام الخاصة بالمنتجات
            ],
          ),
        ),
      ),
    );
  }
}
