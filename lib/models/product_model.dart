// lib/models/product_model.dart

class Product {
  final String id;
  final String collectionId;
  final String name;
  final String description;
  final double price;

  Product({
    required this.id,
    required this.collectionId,
    required this.name,
    required this.description,
    required this.price,
  });

  // Factory constructor เพื่อสร้าง Product object จาก JSON (ข้อมูลที่ได้จาก PocketBase)
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      collectionId: json['collectionId'],
      name: json['name'],
      description: json['description'] ?? '', // ถ้าไม่มี description ให้เป็นค่าว่าง
      price: (json['price'] as num).toDouble(), // แปลงเป็น double
    );
  }
}