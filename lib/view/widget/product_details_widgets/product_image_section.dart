import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/core/constant/color.dart';
import 'package:ecommerce_app/linkapi.dart';
import 'package:flutter/material.dart';

import 'circle_action_button.dart';

class ProductImageSection extends StatelessWidget {
  const ProductImageSection({
    super.key,
    required this.item,
    required this.isFavorite,
    required this.onBack,
    required this.onFavorite,
  });

  final dynamic item;
  final bool isFavorite;
  final VoidCallback onBack;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 390,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFFDCD4FF), Color(0xFFF1EDFF), Color(0xFFE6DEFF)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -90,
            left: -60,
            child: _decorativeCircle(
              size: 230,
              color: Colors.white.withOpacity(0.22),
            ),
          ),
          Positioned(
            bottom: 15,
            right: -70,
            child: _decorativeCircle(
              size: 200,
              color: AppColor.primary.withOpacity(0.08),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(30, 75, 30, 30),
              child: Hero(
                tag: "${item.itemsId}",
                child: CachedNetworkImage(
                  imageUrl: "${AppLink.imagesItems}/${item.itemsImage ?? ''}",
                  fit: BoxFit.contain,
                  placeholder: (context, url) => Center(
                    child: CircularProgressIndicator(color: AppColor.primary),
                  ),
                  errorWidget: (context, url, error) => const Icon(
                    Icons.image_not_supported_outlined,
                    size: 70,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleActionButton(
                    icon: Icons.arrow_forward_ios_rounded,
                    onTap: onBack,
                  ),
                  CircleActionButton(
                    icon: isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    iconColor: isFavorite
                        ? Colors.red
                        : const Color(0xFF29283A),
                    onTap: onFavorite,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 30,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.verified_rounded,
                    color: AppColor.primary,
                    size: 17,
                  ),
                  const SizedBox(width: 7),
                  const Text(
                    "منتج من سوقي",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF29283A),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _decorativeCircle({required double size, required Color color}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
