import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:attendance_helper/src/views/home_view.dart';

class Routes {
  static const String _home = '/';
  static const String _library = '/library';

  static String getHomeRoute() => _home;
  // static String getLibraryRoute() => _library;

  static final List<GetPage> _pages = [
    GetPage(name: _home, page: () => const HomeView()),
    // GetPage(name: _library, page: () => const LibraryView()),
  ];

  static List<GetPage> getRoutes() => _pages;
}
