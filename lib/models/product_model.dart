class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  int qty;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    this.qty = 1,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      price: (json["price"] ?? 0 as num).toDouble(),
      description: json["description"] ?? "",
      category: json["category"] ?? "",
      image: json["image"] ?? "",
      qty: 1,
    );
  }

  @override
  String toString() {
    return 'ProductModel(id: $id, title: $title, price: $price, qty: $qty)';
  }
}