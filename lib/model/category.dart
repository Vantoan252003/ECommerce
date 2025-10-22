class Category {
  const Category(this.icon, this.title, this.id);

  final String icon;
  final String title;
  final String id;
}

final homeCategries = <Category>[
  const Category('assets/icons/category_pen.png', 'Bút viết', 'pen'),
  const Category('assets/icons/category_notebook.png', 'Vở & Sổ', 'notebook'),
  const Category(
      'assets/icons/category_backpack.png', 'Cặp & Balo', 'backpack'),
  const Category('assets/icons/category_tools.png', 'Dụng cụ học tập', 'tools'),
  const Category('assets/icons/category_art.png', 'Mỹ thuật', 'art'),
  const Category(
      'assets/icons/category_calculator.png', 'Máy tính', 'calculator'),
  const Category('assets/icons/category_paper.png', 'Giấy & File', 'paper'),
  const Category('assets/icons/category_others@2x.png', 'Khác', 'others'),
];
