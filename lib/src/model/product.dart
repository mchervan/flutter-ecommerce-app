class Product {
  final int id;
  final String name;
  final String category;
  final String image;
  final double price;
  final bool isliked;
  final bool isSelected;
  
  // PERBAIKAN: Tambahkan required keyword
  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.image,
    required this.price,
    required this.isliked,
    this.isSelected = false,
  });
}