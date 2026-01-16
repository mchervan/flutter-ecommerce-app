class Category {
  final int id;
  final String name;
  final String image;
  final bool isSelected;
  
  // PERBAIKAN: Tambahkan required keyword untuk parameter non-nullable
  Category({
    required this.id,
    required this.name,
    required this.image,
    this.isSelected = false,
  });
}