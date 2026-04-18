import 'package:equatable/equatable.dart';

class ResourceEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String url;
  final String? imageUrl;
  final String? type;

  const ResourceEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.url,
    this.imageUrl,
    this.type,
  });

  @override
  List<Object?> get props => [id, title, description, url, imageUrl, type];
}
