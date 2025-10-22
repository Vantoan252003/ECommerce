import 'package:flutter/material.dart';
import 'package:fresh_store_ui/model/popular.dart';

class MostPupularCategory extends StatefulWidget {
  const MostPupularCategory({super.key});

  @override
  State<MostPupularCategory> createState() => _MostPupularCategoryState();
}

class _MostPupularCategoryState extends State<MostPupularCategory> {
  late final datas = homePopularCategories;

  int _selectIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildBody(context), // 💡 truyền context để truy cập theme
      ],
    );
  }

  Widget _buildBody(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        itemCount: datas.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => _buildItem(context, index),
        separatorBuilder: (BuildContext context, int index) {
          return const SizedBox(width: 12);
        },
      ),
    );
  }

  Widget _buildItem(BuildContext context, int index) {
    final data = datas[index];
    final isActive = _selectIndex == index;
    const radius = BorderRadius.all(Radius.circular(19));

    // 💡 Lấy màu từ theme
    final theme = Theme.of(context);
    final activeColor = theme.colorScheme.primary; // màu chính (nút chọn)
    final inactiveBorder = theme.dividerColor; // màu viền
    final inactiveBackground = theme.cardColor; // màu nền ô chưa chọn
    final textColorActive = theme.colorScheme.onPrimary; // màu chữ khi chọn
    final textColorInactive = theme.textTheme.bodyMedium?.color; // chữ thường

    return Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(
          color: isActive ? activeColor : inactiveBorder,
          width: 2,
        ),
        color: isActive ? activeColor : inactiveBackground,
      ),
      alignment: Alignment.center,
      child: InkWell(
        borderRadius: radius,
        onTap: () => _onTapItem(index),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 20),
          child: Text(
            data.category,
            style: TextStyle(
              color: isActive ? textColorActive : textColorInactive,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // Người dùng chọn category
  void _onTapItem(int index) {
    setState(() {
      _selectIndex = index;
    });
  }
}

// ============================
// Title section
// ============================

class MostPopularTitle extends StatelessWidget {
  const MostPopularTitle({
    Key? key,
    required this.onTapseeAll,
  }) : super(key: key);

  final Function onTapseeAll;

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // 💡 Dòng tiêu đề chính, màu theo theme
        Text(
          'Sản phẩm được yêu thích',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: textColor,
          ),
        ),
        // 💡 Nút “Xem tất cả”, dùng cùng màu chữ theo theme
        TextButton(
          onPressed: () => onTapseeAll(),
          child: Text(
            'Xem tất cả',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: textColor,
            ),
          ),
        ),
      ],
    );
  }
}
