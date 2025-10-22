import 'package:flutter/material.dart';
import 'package:fresh_store_ui/screens/profile/header.dart';
import 'package:fresh_store_ui/screens/auth/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import 'package:fresh_store_ui/theme_controller.dart'; // ⚡ để kết nối với GetX theme

typedef ProfileOptionTap = void Function();

class ProfileOption {
  String title;
  String icon;
  Color? titleColor;
  ProfileOptionTap? onClick;
  Widget? trailing;

  ProfileOption({
    required this.title,
    required this.icon,
    this.onClick,
    this.titleColor,
    this.trailing,
  });

  ProfileOption.arrow({
    required this.title,
    required this.icon,
    this.onClick,
    this.titleColor,
    this.trailing = const Image(
      image: AssetImage('assets/icons/profile/arrow_right@2x.png'),
      width: 24,
      height: 24,
    ),
  });
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static String route() => '/profile';

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static _profileIcon(String last) => 'assets/icons/profile/$last';

  // 🔥 Lấy ThemeController của GetX
  final ThemeController themeController = Get.find();

  get datas => <ProfileOption>[
        ProfileOption.arrow(
            title: 'Sửa hồ sơ', icon: _profileIcon('user@2x.png')),
        ProfileOption.arrow(
            title: 'Địa chỉ', icon: _profileIcon('location@2x.png')),
        ProfileOption.arrow(
            title: 'Thông báo', icon: _profileIcon('notification@2x.png')),
        ProfileOption.arrow(
            title: 'Bảo mật', icon: _profileIcon('shield_done@2x.png')),
        _languageOption(),
        _darkModeOption(), // ✅ đổi tên và logic thành GetX
        ProfileOption.arrow(
            title: 'Trung tâm chăm sóc khách hàng',
            icon: _profileIcon('info_square@2x.png')),
        ProfileOption.arrow(
            title: 'Mời bạn bè', icon: _profileIcon('user@2x.png')),
        ProfileOption(
          title: 'Đăng xuất',
          icon: _profileIcon('logout@2x.png'),
          titleColor: Colors.redAccent,
        ),
      ];

  // ⚙️ Mục chọn ngôn ngữ
  _languageOption() => ProfileOption(
        title: 'Ngôn ngữ',
        icon: _profileIcon('more_circle@2x.png'),
        trailing: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 150),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  'Tiếng Việt (Vi)',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                    // 💡 Sửa màu chữ: lấy theo theme hiện tại
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Image.asset(
                'assets/icons/profile/arrow_right@2x.png',
                width: 20,
                height: 20,
                color: Theme.of(context).iconTheme.color, // 💡 đổi màu icon
              ),
            ],
          ),
        ),
      );

  // 🌙 Nút bật/tắt chế độ tối
  _darkModeOption() => ProfileOption(
        title: 'Chế độ tối',
        icon: _profileIcon('show@2x.png'),
        trailing: Obx(() => Switch(
              value: themeController.isDarkMode.value,
              activeColor: Theme.of(context).colorScheme.primary,
              onChanged: (value) => themeController.toggleTheme(),
            )),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Theme.of(context).scaffoldBackgroundColor, // ⚡ đổi nền theo theme
      body: CustomScrollView(
        slivers: [
          const SliverList(
            delegate: SliverChildListDelegate.fixed([
              Padding(
                padding: EdgeInsets.only(top: 30),
                child: ProfileHeader(),
              ),
            ]),
          ),
          _buildBody(),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return SliverPadding(
      padding: const EdgeInsets.only(top: 10.0),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final data = datas[index];
            return _buildOption(context, index, data);
          },
          childCount: datas.length,
        ),
      ),
    );
  }

  Widget _buildOption(BuildContext context, int index, ProfileOption data) {
    return ListTile(
      leading: Image.asset(
        data.icon,
        scale: 2,
        color: Theme.of(context).iconTheme.color, // ✅ đổi màu icon theo theme
      ),
      title: Text(
        data.title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 18,
          color: data.titleColor ??
              Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.color, // ✅ màu text auto theo theme
        ),
      ),
      trailing: data.trailing,
      onTap: () async {
        if (data.title == 'Đăng xuất') {
          final confirm = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("Xác nhận đăng xuất"),
              content: const Text("Bạn có chắc chắn muốn đăng xuất không?"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text("Hủy"),
                ),
                TextButton(
                  onPressed: () => _doLogout(context),
                  child: const Text("Đăng xuất"),
                ),
              ],
            ),
          );

          if (confirm == true) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.remove('token');
            Navigator.pushNamedAndRemoveUntil(
              context,
              LoginScreen.route(),
              (route) => false,
            );
          }
          return;
        }
        if (data.onClick != null) {
          data.onClick!();
        }
      },
    );
  }

  Future<void> _doLogout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (context) => const LoginScreen()));
  }
}
