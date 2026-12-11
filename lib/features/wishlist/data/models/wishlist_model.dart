class WishlistModel {
  final String title;
  final String description;
  final String image;
  final bool isPublic;
  final bool isActive;

  const WishlistModel({
    required this.title,
    required this.description,
    required this.image,
    required this.isPublic,
    required this.isActive,
  });
}
