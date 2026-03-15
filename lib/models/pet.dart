import 'category.dart';
import 'tag.dart';

class Pet {
  final int id;
  final Category? category;
  final String name;
  final List<String> photoUrls;
  final List<Tag> tags;
  final String status;

  Pet({
    required this.id,
    required this.category,
    required this.name,
    required this.photoUrls,
    required this.tags,
    required this.status,
  });

  factory Pet.fromJson(Map<String, dynamic> json) {
    List<String> photoUrls = [];
    if (json['photoUrls'] != null) {
      for (var item in json['photoUrls']) {
        photoUrls.add(item.toString());
      }
    }

    List<Tag> tags = [];
    if (json['tags'] != null) {
      for (var item in json['tags']) {
        tags.add(Tag.fromJson(item));
      }
    }

    return Pet(
      id: json['id'] ?? 0,
      category:
          json['category'] != null ? Category.fromJson(json['category']) : null,
      name: json['name'] ?? '',
      photoUrls: photoUrls,
      tags: tags,
      status: json['status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category?.toJson(),
      'name': name,
      'photoUrls': photoUrls,
      'tags': tags.map((e) => e.toJson()).toList(),
      'status': status,
    };
  }

  @override
  String toString() {
    return 'Pet(id: $id, name: $name, status: $status, category: ${category?.name ?? "-"}, photoUrls: $photoUrls, tags: ${tags.map((e) => e.name).join(", ")})';
  }
}
