class SpecialOffer {
  final String discount;
  final String title;
  final String detail;
  final String icon;

  SpecialOffer({
    required this.discount,
    required this.title,
    required this.detail,
    required this.icon,
  });
}

final homeSpecialOffers = <SpecialOffer>[
  SpecialOffer(
    discount: '25%',
    title: "Ưu đãi đặc biệt trong hôm nay!",
    detail:
        'Nhanh tay dùng ngay voucher giảm giá cho mỗi đơn hàng, chỉ trong hôm nay ',
    icon: 'assets/icons/products/sofa.png',
  ),
  SpecialOffer(
    discount: '35%',
    title: "Ngày mai sẽ lại tốt hơn!",
    detail: 'Bạn ơi bỏ xíu thời gian đánh giá 5* giúp mình nhé!',
    icon: 'assets/icons/products/shiny_chair.png',
  ),
  SpecialOffer(
    discount: '100%',
    title: "Tiếc quá hôm nay chúng mình không giảm giá!",
    detail: 'Nếu như bạn có vấn đề gì , liên hệ tụi mình nha ',
    icon: 'assets/icons/products/lamp.png',
  ),
  SpecialOffer(
    discount: '75%',
    title: "Cái này chỉ giành cho bạn!",
    detail: 'Mong bạn hạnh phúc khi tới đây',
    icon: 'assets/icons/products/plastic_chair@2x.png',
  ),
  SpecialOffer(
    discount: '65%',
    title: "Làm cái này tại nhà!",
    detail: 'Nếu có gì rắc rối , hãy nói với tôi',
    icon: 'assets/icons/products/book_case@2x.png',
  ),
];
