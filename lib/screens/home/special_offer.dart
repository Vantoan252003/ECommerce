import 'package:flutter/material.dart';
import 'package:fresh_store_ui/model/category.dart';
import 'package:fresh_store_ui/model/special_offer.dart';
import 'package:fresh_store_ui/screens/mostpopular/most_popular_screen.dart';
import '../../components/special_offer_widget.dart';

typedef SpecialOffersOnTapSeeAll = void Function();

class SpecialOffers extends StatefulWidget {
  final SpecialOffersOnTapSeeAll? onTapSeeAll;
  const SpecialOffers({super.key, this.onTapSeeAll});

  @override
  State<SpecialOffers> createState() => _SpecialOffersState();
}

class _SpecialOffersState extends State<SpecialOffers> {
  late final List<Category> categories = homeCategries;
  late final List<SpecialOffer> specials = homeSpecialOffers;

  int selectIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyMedium?.color;

    return Column(
      children: [
        _buildTitle(theme, textColor),
        const SizedBox(height: 24),
        Stack(
          children: [
            // 💡 Nền container đổi theo theme
            Container(
              height: 181,
              decoration: BoxDecoration(
                color: theme.cardColor.withOpacity(0.5),
                borderRadius: const BorderRadius.all(Radius.circular(32)),
              ),
              child: PageView.builder(
                itemBuilder: (context, index) {
                  final data = specials[index];
                  return SpecialOfferWidget(context, data: data, index: index);
                },
                itemCount: specials.length,
                allowImplicitScrolling: true,
                onPageChanged: (value) {
                  setState(() => selectIndex = value);
                },
              ),
            ),
            _buildPageIndicator(theme),
          ],
        ),
        const SizedBox(height: 24),
        GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            mainAxisExtent: 100,
            mainAxisSpacing: 24,
            crossAxisSpacing: 24,
            maxCrossAxisExtent: 77,
          ),
          itemBuilder: ((context, index) {
            final data = categories[index];
            return GestureDetector(
              onTap: () =>
                  Navigator.pushNamed(context, MostPopularScreen.route()),
              child: Column(
                children: [
                  // 💡 Nền card icon tự đổi màu theo theme
                  Container(
                    decoration: BoxDecoration(
                      color: theme.cardColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Image.asset(
                        data.icon,
                        width: 28,
                        height: 28,
                        color: theme.iconTheme.color, // icon đổi theo theme
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  FittedBox(
                    child: Text(
                      data.title,
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }

  // 🔹 Tiêu đề trên cùng: “Special Offers” và “See All”
  Widget _buildTitle(ThemeData theme, Color? textColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Ưu đãi đặc biệt',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: textColor,
          ),
        ),
        TextButton(
          onPressed: () => widget.onTapSeeAll?.call(),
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

  // 🔹 Dấu chấm chuyển trang (page indicator)
  Widget _buildPageIndicator(ThemeData theme) {
    List<Widget> list = [];
    for (int i = 0; i < specials.length; i++) {
      list.add(i == selectIndex
          ? _indicator(true, theme)
          : _indicator(false, theme));
    }
    return Container(
      height: 181,
      alignment: Alignment.bottomCenter,
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: list,
      ),
    );
  }

  // 🔹 Dấu chấm kích hoạt / không kích hoạt
  Widget _indicator(bool isActive, ThemeData theme) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      margin: const EdgeInsets.symmetric(horizontal: 5.0),
      height: 4.0,
      width: isActive ? 16 : 4.0,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(2)),
        // 💡 Màu chấm theo theme
        color: isActive
            ? theme.colorScheme.primary
            : theme.disabledColor.withOpacity(0.5),
      ),
    );
  }
}
