import 'package:equatable/equatable.dart';

class MenuItemEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final String? imageUrl;
  final bool isSafe;

  const MenuItemEntity({
    required this.id,
    required this.name,
    required this.description,
    this.imageUrl,
    this.isSafe = true,
  });

  @override
  List<Object?> get props => [id, name, description, imageUrl, isSafe];
}
