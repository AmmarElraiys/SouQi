import 'package:ecommerce_app/view/screen/home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class HomeScreenController extends GetxController {
  changePage(int currentpage);
}

class HomeScreenControllerImp extends HomeScreenController {
  int currentpage = 0;
  List<Widget> pages = [
    const Home(),
    Center(child: Text('97'.tr)),
    Center(child: Text('98'.tr)),
    Center(child: Text('99'.tr)),
    Center(child: Text('100'.tr)),
  ];
  final navItems = [
    {'icon': Icons.home_outlined, 'label': '101'.tr},
    {'icon': Icons.favorite_border, 'label': '97'.tr},
    {'icon': Icons.settings_outlined, 'label': '99'.tr},
    {'icon': Icons.person_outline, 'label': '100'.tr},
  ];
  @override
  changePage(int i) {
    currentpage = i;
    update();
  }
}
