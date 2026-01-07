class PinModel {
  final String id;
  final String imageUrl;
  final String title;
  final String author;
  final String authorImage;
  final int likes;

  PinModel({
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.author,
    required this.authorImage,
    required this.likes,
  });

  factory PinModel.fromJson(Map<String, dynamic> json) {
    return PinModel(
      id: json['id'] ?? '',
      imageUrl: json['urls']?['regular'] ?? 'https://picsum.photos/400/600',
      title: json['alt_description'] ?? 'Beautiful Image',
      author: json['user']?['name'] ?? 'Anonymous',
      authorImage: json['user']?['profile_image']?['small'] ?? 'https://i.pravatar.cc/150',
      likes: json['likes'] ?? 0,
    );
  }
}