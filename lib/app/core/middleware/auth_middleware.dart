import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_routes.dart';
import '../services/auth_service.dart';

/// Menyimpan rute tujuan saat user dicegat, biar bisa balik setelah login.
class PendingRoute {
  static String? route;
  static Object? args;

  static void set(String r, [Object? a]) {
    route = r;
    args = a;
  }

  static (String?, Object?) take() {
    final r = route;
    final a = args;
    route = null;
    args = null;
    return (r, a);
  }
}

class AuthMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    if (Get.find<AuthService>().isLoggedIn) return null;
    PendingRoute.set(route ?? Routes.HOME);
    return const RouteSettings(name: Routes.LOGIN);
  }
}
