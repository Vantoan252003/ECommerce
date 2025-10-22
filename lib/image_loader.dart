import 'package:flutter/material.dart';

class ImageLoader {
  static const String rootPath = 'assets/icons';

  /// Load ảnh từ assets
  /// Ví dụ: ImageLoader.imageAsset('tabbar/light/Home@2x.png', fit: BoxFit.contain)
  static Image imageAsset(
    String icon, {
    BoxFit fit = BoxFit.contain, // 👈 thêm giá trị mặc định
    double? width,
    double? height,
    Color? color,
  }) {
    final normalized = icon.startsWith('/') ? icon.substring(1) : icon;
    return Image.asset(
      '$rootPath/$normalized',
      fit: fit,         // ✅ truyền fit vào đây
      width: width,     // ✅ hỗ trợ thêm width
      height: height,   // ✅ hỗ trợ thêm height
      color: color,     // ✅ hỗ trợ thêm tô màu nếu muốn
    );
  }

  /// Load ảnh từ Internet
  static Image imageNet(String url, {BoxFit fit = BoxFit.cover}) {
    return Image.network(
      url,
      fit: fit,
    );
  }
}
