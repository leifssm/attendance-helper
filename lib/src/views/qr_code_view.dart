import 'package:attendance_helper/src/features/fluid/domain/fluid.dart';
import 'package:attendance_helper/src/features/fluid/presentation/loading.dart';
import 'package:attendance_helper/src/features/pocketbase/data/pocketbase_repository.dart';
import 'package:attendance_helper/src/features/pocketbase/domain/attendance_code.dart';
import 'package:attendance_helper/src/utils/extensions/getx.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrCodeViewController extends GetxController {
  final attendanceId = Fluid.init<AttendanceCode?>(null);

  void test() async {
    attendanceId.updateAsync(pb.getAttendanceCode);
  }
}

class QrCodeView extends GetView<QrCodeViewController> {
  const QrCodeView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(QrCodeViewController());
    return Column(
      children: [
        Loading(
          value: controller.attendanceId,
          builder:
              (attendance) => QrImageView(
                data: attendance?.attendanceId.toString() ?? "",
                version: QrVersions.auto,
                size: 200.0,
              ),
        ),
        TextButton(onPressed: controller.test, child: Text("klikklakk")),
      ],
    );
  }
}
