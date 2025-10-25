import 'package:attendance_helper/src/features/fluid/domain/fluid.dart';
import 'package:attendance_helper/src/features/pocketbase/domain/attendance_code.dart';
import 'package:attendance_helper/src/utils/extensions/getx.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllQrCodesViewController extends GetxController {
  final codes = Fluid.list<AttendanceCode>();

  void loadCodes() async {
    codes.updateAsync(pb.getAllAttendanceCodes);
  }

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
    loadCodes();
  }
}

class AllQrCodesView extends GetView<AllQrCodesViewController> {
  const AllQrCodesView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AllQrCodesViewController());
    return Obx(
      () => ListView.builder(
        itemCount: controller.codes.length,
        itemBuilder: (context, index) {
          final code = controller.codes[index];
          return ListTile(
            title: Text(code.attendanceId.toString()),
            subtitle: Text(code.id),
            leading: Icon(Icons.qr_code),
          );
        },
      ),
    );
  }
}
