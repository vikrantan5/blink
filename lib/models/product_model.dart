class ProductModel {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final double? mrp;
  final String weight;
  final double rating;
  final int reviewCount;
  final String deliveryTime;
  final String? discount;
  final String category;

  ProductModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    this.mrp,
    required this.weight,
    required this.rating,
    required this.reviewCount,
    required this.deliveryTime,
    this.discount,
    required this.category,
  });

  // Calculate discount percentage
  String? get discountPercent {
    if (mrp != null && mrp! > price) {
      final percent = ((mrp! - price) / mrp! * 100).round();
      return '$percent% OFF';
    }
    return null;
  }
}
