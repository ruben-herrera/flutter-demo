class Product {
  int id;
  String title;
  double price;
  String category;
  String thumbnail;
  String description;
  String brand;
  String sku;
  double rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.thumbnail,
    this.description = '',
    this.brand = '',
    this.sku = '',
    this.rating = 0,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: json['price'],
      category: json['category'],
      thumbnail: json['thumbnail'],
      description: json['description'],
      brand: json['brand'],
      sku: json['sku'],
      rating: json['rating'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'category': category,
      'thumbnail': thumbnail,
      'description': description,
      'brand': brand,
      'sku': sku,
      'rating': rating,
    };
  }
}
