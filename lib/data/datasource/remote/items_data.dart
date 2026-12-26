import 'package:ecommerce_app/core/class/crud.dart';
import 'package:ecommerce_app/linkapi.dart';

class ItemsData {
  Crud crud;
  ItemsData(this.crud);

  // تحديد نوع الإرجاع صراحة لتجنب تحذيرات المحلل البرمجي
  Future<dynamic> getData(String id, String userid) async {
    var response = await crud.postData(AppLink.items, {
      "id": id.toString(),
      "userid": userid,
    });
    return response.fold((l) => l, (r) => r);
  }
}
