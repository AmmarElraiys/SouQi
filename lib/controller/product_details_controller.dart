import 'package:ecommerce_app/data/model/items_model.dart';
import 'package:get/get.dart';

abstract class ProductDetailsController extends GetxController {
  intialData();
}

class ProductDetailsControllerImp extends ProductDetailsController {
  List subitems = [
    {"name": "red", "id": 1, "active": "0"},
    {"name": "blue", "id": 2, "active": "0"},
    {"name": "black", "id": 3, "active": "1"},
  ];
  late ItemsModel itemsModel;
  onInit() {
    intialData();
    super.onInit();
  }

  @override
  intialData() {
    itemsModel = Get.arguments['itemsmodel'];
  }
}
