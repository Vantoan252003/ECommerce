import 'package:flutter/material.dart';
import 'package:fresh_store_ui/routes.dart';
import 'package:fresh_store_ui/screens/auth/login_screen.dart';
import 'package:fresh_store_ui/screens/tabbar/tabbar.dart';
import 'package:fresh_store_ui/services/auth_service.dart';
import 'package:fresh_store_ui/theme.dart';
import 'package:get/get.dart'; // ⚙️ GetX để điều khiển theme
// 🎨 chứa lightTheme và darkTheme
import 'package:fresh_store_ui/theme_controller.dart';
import 'package:get_storage/get_storage.dart'; // 💡 chứa logic đổi theme

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  // Lấy token từ SharedPreferences (xác định xem user đã đăng nhập chưa)
  final token = await AuthService.getToken();

  // Khởi tạo GetX Controller (theme)
  final ThemeController themeController = Get.put(ThemeController());

  // ⚡ Chạy app bằng GetMaterialApp (thay vì MaterialApp)
  runApp(FreshBuyerApp(
    initialScreen: token != null,
    themeController: themeController,
  ));
}

class FreshBuyerApp extends StatelessWidget {
  final bool initialScreen;
  final ThemeController themeController;

  const FreshBuyerApp({
    super.key,
    required this.initialScreen,
    required this.themeController,
  });

  @override
  Widget build(BuildContext context) {
    // Obx = widget lắng nghe thay đổi từ biến .obs trong ThemeController
    return Obx(() => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Fresh-Buyer',
          theme: lightTheme(), // Giao diện sáng (từ theme.dart)
          darkTheme: darkTheme(), // Giao diện tối (từ theme.dart)
          themeMode: themeController.isDarkMode.value
              ? ThemeMode.dark
              : ThemeMode.light, // Dựa theo trạng thái trong controller
          routes: routes,

          // ✅ Nếu có token => vào FRTabbarScreen, ngược lại => LoginScreen
          home: initialScreen ? const FRTabbarScreen() : const LoginScreen(),
        ));
  }
}
