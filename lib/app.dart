import 'package:attendance_helper/src/features/pocketbase/data/pocketbase_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'src/themes/attendance_helper_theme.dart';
import 'src/views/routes.dart';

import 'src/localization/attendance_helper_translations.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PocketBaseRepository());
    
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AttendanceHelperTheme.createTheme(),
      translations: AttendanceHelperTranslations(),
      locale: Locale('no', 'NO'),
      getPages: Routes.getRoutes(),
      initialRoute: Routes.getHomeRoute(),
    );
  }
}
