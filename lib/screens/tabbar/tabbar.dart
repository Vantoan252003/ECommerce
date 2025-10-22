import 'package:flutter/material.dart';
import 'package:fresh_store_ui/image_loader.dart';
import 'package:fresh_store_ui/screens/profile/profile_screen.dart';
import 'package:fresh_store_ui/screens/test/test_screen.dart';
import 'package:fresh_store_ui/size_config.dart';
import 'package:fresh_store_ui/screens/home/home_screen.dart';

class TabbarItem {
  final String lightIcon;
  final String boldIcon;
  final String label;

  TabbarItem({
    required this.lightIcon,
    required this.boldIcon,
    required this.label,
  });
}

class FRTabbarScreen extends StatefulWidget {
  const FRTabbarScreen({super.key});

  @override
  State<FRTabbarScreen> createState() => _FRTabbarScreenState();
}

class _FRTabbarScreenState extends State<FRTabbarScreen> {
  int _select = 0;

  final screens = [
    const HomeScreen(
      title: 'Chào mừng bạn đến với gian hàng của chúng tôi',
    ),
    const TestScreen(title: 'Cart'),
    const TestScreen(title: 'Orders'),
    const ProfileScreen(),
  ];

  List<TabbarItem> get items => [
        TabbarItem(
          lightIcon: 'tabbar/light/Home@2x.png',
          boldIcon: 'tabbar/bold/Home@2x.png',
          label: 'Trang chủ',
  
        ),
        TabbarItem(
          lightIcon: 'tabbar/light/Bag@2x.png',
          boldIcon: 'tabbar/bold/Bag@2x.png',
          label: 'Thẻ',
        ),
        TabbarItem(
          lightIcon: 'tabbar/light/Buy@2x.png',
          boldIcon: 'tabbar/bold/Buy@2x.png',
          label: 'Đơn hàng',
        ),
        TabbarItem(
          lightIcon: 'tabbar/light/Profile@2x.png',
          boldIcon: 'tabbar/bold/Profile@2x.png',
          label: 'Hồ sơ của tôi',
        ),
      ];

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    final theme = Theme.of(context);

    return Scaffold(
      // Hiển thị màn hình hiện tại
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        top: true,
        bottom: false, 
        child: screens[_select],
      ),
      // ✅ CUSTOM BOTTOM NAVIGATION BAR — không còn widget BottomNavigationBar
      bottomNavigationBar: SafeArea(
        child: Container(
          clipBehavior: Clip.antiAlias,
          height: 85,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            final item = items[index];
            final isSelected = _select == index;

            return GestureDetector(
              onTap: () => setState(() => _select = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: isSelected
                      ? theme.colorScheme.primary.withOpacity(0.08)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 👇 Icon có animation scale khi chọn
                    AnimatedScale(
                      scale: isSelected ? 1.15 : 1.0,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOutBack,
                      child: SizedBox(
                        height: isSelected ? 34 : 28,
                        width: isSelected ? 34 : 28,
                        child: ImageLoader.imageAsset(
                          isSelected ? item.boldIcon : item.lightIcon,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.label,
                      style: TextStyle(
                        color: isSelected
                            ? theme.colorScheme.primary
                            : Colors.grey[600],
                        fontSize: isSelected ? 11 : 10,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    ),
    );
  }
}
