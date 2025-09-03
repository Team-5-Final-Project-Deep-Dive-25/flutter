class AllProduct {
  String? categoryId;
  String? sId;
  String? name;
  String? description;
  int? price;
  int? stock;
  String? categortyId;
  String? discountId;
  int? rate;
  List<String>? images;

  AllProduct(
      {this.categoryId,
      this.sId,
      this.name,
      this.description,
      this.price,
      this.stock,
      this.categortyId,
      this.discountId,
      this.rate,
      this.images});

factory AllProduct.fromJson(Map<String, dynamic> json) {
    return AllProduct(
      categoryId: json['categoryId'],
      sId: json['_id'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      stock: json['stock'],
      categortyId: json['categortyId'],
      discountId: json['discountId'],
      rate: json['rate'],
      images: json['images'].cast<String>(),
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['categoryId'] = this.categoryId;
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['description'] = this.description;
    data['price'] = this.price;
    data['stock'] = this.stock;
    data['categortyId'] = this.categortyId;
    data['discountId'] = this.discountId;
    data['rate'] = this.rate;
    data['images'] = this.images;
    return data;
  }
}