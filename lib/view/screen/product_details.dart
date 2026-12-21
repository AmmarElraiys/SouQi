import 'package:ecommerce_app/controller/product_details_controller.dart';
import 'package:ecommerce_app/view/widget/product_details_widgets/product_bottom_bar.dart';
import 'package:ecommerce_app/view/widget/product_details_widgets/product_image_section.dart';
import 'package:ecommerce_app/view/widget/product_details_widgets/product_info_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  ProductDetailsControllerImp controller = Get.put(
    ProductDetailsControllerImp(),
  );

  @override
  Widget build(BuildContext context) {
    final item = controller.itemsModel;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F7FC),
        bottomNavigationBar: ProductBottomBar(
          item: item,
          quantity: 1,
          onIncrease: () {
            print('+');
          },
          onDecrease: () {
            print('-');
          },
          onAddToCart: () {
            print('Add to Cart');
            // اربط هنا دالة إضافة المنتج للسلة الموجودة في Controller.
            // مرّر item و quantity حسب توقيع الدالة عندك.
          },
        ),
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: ProductImageSection(
                item: item,
                isFavorite: true, // يمكنك تعديل القيمة حسب حالة المفضلة للمنتج.
                onBack: Get.back,
                onFavorite: () {
                  // اربط هنا دالة المفضلة في Controller.
                },
              ),
            ),
            SliverToBoxAdapter(child: ProductInfoSection(item: item)),
          ],
        ),
      ),
    );
  }
}
