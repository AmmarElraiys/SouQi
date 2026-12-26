import 'package:ecommerce_app/core/class/statusrequest.dart';
import 'package:ecommerce_app/core/constant/approutes.dart';
import 'package:ecommerce_app/core/functions/handlingdata.dart';
import 'package:ecommerce_app/core/services/services.dart';
import 'package:ecommerce_app/data/datasource/remote/items_data.dart';
import 'package:ecommerce_app/data/model/items_model.dart';
import 'package:get/get.dart';

abstract class ItemsController extends GetxController {
  // ignore: strict_top_level_inference
  intialData();
  // ignore: strict_top_level_inference
  changeCat(int? val, String catidval);
  // ignore: non_constant_identifier_names, strict_top_level_inference
  getItems(String Categoriid);
  // ignore: strict_top_level_inference
  goToPageProductDetails(ItemsModel itmesModel);
}

class ItemsControllerImp extends ItemsController {
  List categories = [];
  List data = [];
  String? catid;
  int? selectedcat;
  late StatusRequest statusRequest;
  ItemsData itemsData = ItemsData(Get.find());
  MyServices myServices = Get.find();

  @override
  void onInit() {
    intialData();
    super.onInit();
  }

  @override
  intialData() {
    categories = Get.arguments['catigories'];
    selectedcat = Get.arguments['setectcat'];
    catid = Get.arguments['catid'];
    getItems(catid!);
  }

  @override
  changeCat(val, catidval) {
    selectedcat = val;
    catid = catidval;
    getItems(catid!);
    update();
  }

  @override
  // ignore: non_constant_identifier_names
  getItems(Categoriid) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    var response = await itemsData.getData(
      Categoriid,
      myServices.sharedPreferences.getString("id")!,
    );
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  goToPageProductDetails(ItemsModel itmesModel) {
    Get.toNamed(
      AppRoutes.productdetails,
      arguments: {"itemsmodel": itmesModel},
    );
  }
}
