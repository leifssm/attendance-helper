import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppScaffoldController extends GetxController {
  final selectedIndex = 0.obs;
  final List<PageItem> pageItems;

  AppScaffoldController(this.pageItems);

  void setSelectedIndex(int index) {
    selectedIndex.value = index;
  }

  Widget get currentPage => pageItems[selectedIndex.value].page;

  List<BottomNavigationBarItem> get barItems => [
    for (final route in pageItems) route.barItem,
  ];
}

class PageItem {
  final Widget page;
  final BottomNavigationBarItem barItem;

  const PageItem({required this.page, required this.barItem});
}

class AppScaffold extends GetView<AppScaffoldController> {
  final List<PageItem> pageItems;

  const AppScaffold({super.key, required this.pageItems});

  @override
  Widget build(BuildContext context) {
    Get.put(AppScaffoldController(pageItems));
    return Scaffold(
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.selectedIndex.value,
          onTap: controller.setSelectedIndex,
          items: controller.barItems,
        ),
      ),
      body: Obx(() => controller.currentPage),
    );
  }
}
