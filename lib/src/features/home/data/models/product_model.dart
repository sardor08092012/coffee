class ProductModel {
  final int? id;
  final String? name;
  final String? description;
  final double? price;
  final List<ProductImage>? images;
  final DateTime? createdAt;

  ProductModel({
    this.id,
    this.name,
    this.description,
    this.price,
    this.images,
    this.createdAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"],
      name: json["name"],
      description: json["description"],
      price: double.tryParse(json["price"].toString()),
      images: json["images"] == null
          ? []
          : List<ProductImage>.from(
              json["images"].map((x) => ProductImage.fromJson(x))),
      createdAt: json["created_at"] == null
          ? null
          : DateTime.parse(json["created_at"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "description": description,
      "price": price,
      "images": images?.map((e) => e.toJson()).toList(),
      "created_at": createdAt?.toIso8601String(),
    };
  }
}

class ProductImage {
  final int? id;
  final String? image;

  ProductImage({
    this.id,
    this.image,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      id: json["id"],
      image: json["image"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "image": image,
    };
  }
}