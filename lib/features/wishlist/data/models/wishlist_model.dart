class WishlistModel {
  final String title;
  final String description;
  final String image;
  final bool isPublic;
  final bool isActive;
  final bool? isPrivate;

  const WishlistModel({
    required this.title,
    required this.description,
    required this.image,
    required this.isPublic,
    this.isPrivate,
    required this.isActive,
  });
}
