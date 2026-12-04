class Place {
  final int id;
  final String name;
  final String location;
  final String category;
  final String imageUrl;
  final double rating;
  final String description;
  final bool favorite;

  const Place({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.imageUrl,
    required this.rating,
    required this.description,
    required this.favorite,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? '',
      location: (json['location'] as String?) ?? '',
      category: (json['category'] as String?) ?? 'All',
      imageUrl: (json['imageUrl'] as String?) ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      description: (json['description'] as String?) ?? '',
      favorite: (json['favorite'] as bool?) ?? false,
    );
  }

  Place copyWith({bool? favorite}) {
    return Place(
      id: id,
      name: name,
      location: location,
      category: category,
      imageUrl: imageUrl,
      rating: rating,
      description: description,
      favorite: favorite ?? this.favorite,
    );
  }
}
