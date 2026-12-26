import 'package:ecommerce_app/core/class/statusrequest.dart';
import 'package:ecommerce_app/core/functions/handlingdata.dart';
import 'package:ecommerce_app/core/services/services.dart';
import 'package:ecommerce_app/data/datasource/remote/favorite_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoriteController extends GetxController {
  Map<String, int> isFavorite = {};

  List data = [];

  StatusRequest statusRequest = StatusRequest.none;

  final FavoriteData favoriteData = FavoriteData(Get.find());
  final MyServices myServices = Get.find();

  final Set<String> pendingFavorites = {};

  // تحديث حالة المفضلة
  void setFavorite(String id, int value) {
    isFavorite[id] = value;
    update();
  }

  // إضافة منتج إلى المفضلة
  Future<bool> addFavorite(String itemsid) async {
    final userId = myServices.sharedPreferences.getString("id");

    if (userId == null || userId.isEmpty) {
      Get.snackbar("تنبيه", "يرجى تسجيل الدخول أولاً");
      return false;
    }

    try {
      final response = await favoriteData.addFavorite(userId, itemsid);
      final status = handlingData(response);

      if (status == StatusRequest.success && response['status'] == "success") {
        Get.snackbar(
          "تمت الإضافة ❤️",
          "تمت إضافة المنتج إلى المفضلة بنجاح",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade50,
          colorText: Colors.green.shade900,
          margin: const EdgeInsets.all(12),
          borderRadius: 12,
          duration: const Duration(seconds: 2),
        );

        return true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  // حذف منتج من المفضلة
  Future<bool> removeFavorite(String itemsid) async {
    final userId = myServices.sharedPreferences.getString("id");

    if (userId == null || userId.isEmpty) {
      Get.snackbar("تنبيه", "يرجى تسجيل الدخول أولاً");
      return false;
    }

    try {
      final response = await favoriteData.removeFavorite(userId, itemsid);
      final status = handlingData(response);

      if (status == StatusRequest.success && response['status'] == "success") {
        Get.snackbar(
          "تمت الإزالة",
          "تمت إزالة المنتج من المفضلة",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade50,
          colorText: Colors.red.shade900,
          margin: const EdgeInsets.all(12),
          borderRadius: 12,
          duration: const Duration(seconds: 2),
        );

        return true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  // التبديل بين الإضافة والحذف
  Future<void> toggleFavorite(String itemsid) async {
    if (pendingFavorites.contains(itemsid)) return;

    final previousValue = isFavorite[itemsid] ?? 0;
    final newValue = previousValue == 1 ? 0 : 1;

    pendingFavorites.add(itemsid);

    // تحديث القلب مباشرة
    setFavorite(itemsid, newValue);

    try {
      final bool success = newValue == 1
          ? await addFavorite(itemsid)
          : await removeFavorite(itemsid);

      if (!success) {
        // استعادة الحالة السابقة عند الفشل
        setFavorite(itemsid, previousValue);

        Get.snackbar("تنبيه", "تعذر تحديث المفضلة، حاول مرة أخرى");
      }
    } finally {
      pendingFavorites.remove(itemsid);
      update();
    }
  }
}
