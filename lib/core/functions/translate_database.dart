import 'package:ecommerce_app/core/services/services.dart';
import 'package:get/get.dart';

// ignore: strict_top_level_inference
dynamic translateDatabase(columnar, columnen) {
  MyServices myServices = Get.find();
  if (myServices.sharedPreferences.getString("lang") == "ar") {
    return columnar;
  } else {
    return columnen;
  }
}
