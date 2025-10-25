import 'package:attendance_helper/src/features/pocketbase/data/pocketbase_repository.dart';
import 'package:get/get.dart';

extension Repos on GetxController {
  PocketBaseRepository get pb => Get.find<PocketBaseRepository>();
}
