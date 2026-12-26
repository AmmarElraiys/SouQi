import 'package:ecommerce_app/core/class/crud.dart';
import 'package:ecommerce_app/linkapi.dart';

class FavoriteData {
  Crud crud;

  FavoriteData(this.crud);

  Future<dynamic> addFavorite(String userid, String itemsid) async {
    var response = await crud.postData(AppLink.addFavorite, {
      "itemsid": itemsid,
      "userid": userid,
    });

    return response.fold((l) => l, (r) => r);
  }

  Future<dynamic> removeFavorite(String userid, String itemsid) async {
    var response = await crud.postData(AppLink.removeFavorite, {
      "itemsid": itemsid,
      "userid": userid,
    });

    return response.fold((l) => l, (r) => r);
  }
}
