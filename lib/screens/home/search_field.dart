import 'dart:developer';
import 'package:flutter/material.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 70,
      decoration: BoxDecoration(
        // 💡 Dùng màu nền theo theme thay vì màu cứng
        color: theme.inputDecorationTheme.fillColor ??
            theme.cardColor.withOpacity(0.1),
        borderRadius: const BorderRadius.all(Radius.circular(16)),
      ),
      child: Center(
        child: TextField(
          onChanged: (value) => log(value),
          style: TextStyle(
            // 💡 Màu chữ theo theme
            color: theme.textTheme.bodyMedium?.color,
            fontSize: 14,
          ),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 28, vertical: 25),
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            hintText: "Tìm kiếm",
            prefixIcon: Icon(
              Icons.search,
              color: theme.iconTheme.color, // 💡 icon theo theme
            ),
            hintStyle: TextStyle(
              fontSize: 16,
              color: theme.hintColor, // 💡 gợi ý chữ nhạt hơn theo theme
            ),
            labelStyle: TextStyle(
              fontSize: 14,
              color: theme.textTheme.bodyMedium?.color, // 💡 nhãn theo theme
            ),
          ),
        ),
      ),
    );
  }
}
