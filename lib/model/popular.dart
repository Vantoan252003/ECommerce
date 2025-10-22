class PopularCategory {
  final String category;
  final String id;

  PopularCategory({this.category = '', this.id = ''});
}

class Product {
  final String title;
  final double star;
  final int sold;
  final double price;
  final String icon;
  final String id;

  Product({this.title = '', this.star = 0.0, this.sold = 0, this.price = 0.0, this.icon = '', this.id = '0'});
}

final homePopularCategories = [
  PopularCategory(category: 'Tất cả', id: '1'),
  PopularCategory(category: 'Bút viết', id: '2'),
  PopularCategory(category: 'Vở & Sổ', id: '3'), 
  PopularCategory(category: 'Cặp & Balo', id: '4'),
  PopularCategory(category: 'Dụng cụ học tập', id: '5'),
  PopularCategory(category: 'Mỹ thuật', id: '6'),
  PopularCategory(category: 'Máy tính', id: '7'),
  PopularCategory(category: 'Giấy & File', id: '8'),
];

final homePopularProducts = [
  Product(
    title: 'Bút bi Thiên Long',
    star: 4.8,
    sold: 12374,
    price: 5.00,
    icon: 'assets/icons/products/pen_thienlong.png',
  ),
  Product(
    title: 'Balo Học Sinh TPHCM',
    star: 4.7,
    sold: 8483,
    price: 145.00,
    icon: 'assets/icons/products/backpack_student.png',
  ),
  Product(
    title: 'Vở Campus 4 Ly',
    star: 4.5,
    sold: 15937,
    price: 12.00,
    icon: 'assets/icons/products/notebook_campus.png',
  ),
  Product(
    title: 'Hộp Bút 30 Màu',
    star: 4.9,
    sold: 7174,
    price: 85.00,
    icon: 'assets/icons/products/colorpen_set.png',
  ),
  Product(
    title: 'Thước Kẻ 30cm',
    star: 4.6,
    sold: 9843,
    price: 8.00,
    icon: 'assets/icons/products/ruler_30cm.png',
  ),
  Product(
    title: 'Máy Tính Casio',
    star: 4.8,
    sold: 6758,
    price: 159.00,
    icon: 'assets/icons/products/calculator_casio.png',
  ),
];
