class Categories {
  final String idCategory;
  final String category;
  final String categoryThumb;
  final String categoryDescription;

  Categories({
    required this.idCategory,
    required this.category,
    required this.categoryThumb,
    required this.categoryDescription,
  });

  factory Categories.fromJson(Map<String, dynamic> json) {
    return Categories(
      idCategory: json['idCategory'] ?? '',
      category: json['strCategory'] ?? '',
      categoryThumb: json['strCategoryThumb'] ?? '',
      categoryDescription: json['strCategoryDescription'] ?? '',
    );
  }
}
