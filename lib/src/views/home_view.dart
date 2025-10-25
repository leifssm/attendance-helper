import 'package:attendance_helper/src/components/app_scaffold.dart';
import 'package:attendance_helper/src/views/all_qr_codes_view.dart';
import 'package:attendance_helper/src/views/qr_code_view.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      pageItems: [
        PageItem(
          barItem: BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner),
            label: "Vis QR",
          ),
          page: const QrCodeView(),
        ),
        PageItem(
          barItem: BottomNavigationBarItem(
            icon: Icon(Icons.library_add),
            label: "Legg til",
          ),
          page: const AllQrCodesView(),
        ),
      ],
    );
  }
}
