/// Modelo de dados para um especialista no app SOCIAL TEST
/// Representa um profissional com suas informações e especialidades
class Specialist {
  final String id;
  final String name;
  final String position;
  final String company;
  final String avatarUrl;
  final double rating;
  final int yearsOfExperience;
  final bool isNew;
  final bool isOnline;
  final String description;
  final List<String> skills;
  final List<SocialMedia> socialMedias;
  final bool isFavorite;
  final int completedProjects;
  final String location;

  const Specialist({
    required this.id,
    required this.name,
    required this.position,
    required this.company,
    required this.avatarUrl,
    required this.rating,
    required this.yearsOfExperience,
    required this.isNew,
    required this.isOnline,
    required this.description,
    required this.skills,
    required this.socialMedias,
    required this.isFavorite,
    required this.completedProjects,
    required this.location,
  });

  /// Cria uma cópia do especialista com valores atualizados
  Specialist copyWith({
    String? id,
    String? name,
    String? position,
    String? company,
    String? avatarUrl,
    double? rating,
    int? yearsOfExperience,
    bool? isNew,
    bool? isOnline,
    String? description,
    List<String>? skills,
    List<SocialMedia>? socialMedias,
    bool? isFavorite,
    int? completedProjects,
    String? location,
  }) {
    return Specialist(
      id: id ?? this.id,
      name: name ?? this.name,
      position: position ?? this.position,
      company: company ?? this.company,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      rating: rating ?? this.rating,
      yearsOfExperience: yearsOfExperience ?? this.yearsOfExperience,
      isNew: isNew ?? this.isNew,
      isOnline: isOnline ?? this.isOnline,
      description: description ?? this.description,
      skills: skills ?? this.skills,
      socialMedias: socialMedias ?? this.socialMedias,
      isFavorite: isFavorite ?? this.isFavorite,
      completedProjects: completedProjects ?? this.completedProjects,
      location: location ?? this.location,
    );
  }

  /// Converte o especialista para um Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'position': position,
      'company': company,
      'avatarUrl': avatarUrl,
      'rating': rating,
      'yearsOfExperience': yearsOfExperience,
      'isNew': isNew,
      'isOnline': isOnline,
      'description': description,
      'skills': skills,
      'socialMedias': socialMedias.map((sm) => sm.toJson()).toList(),
      'isFavorite': isFavorite,
      'completedProjects': completedProjects,
      'location': location,
    };
  }

  /// Cria um especialista a partir de um Map
  factory Specialist.fromJson(Map<String, dynamic> json) {
    return Specialist(
      id: json['id'] as String,
      name: json['name'] as String,
      position: json['position'] as String,
      company: json['company'] as String,
      avatarUrl: json['avatarUrl'] as String,
      rating: (json['rating'] as num).toDouble(),
      yearsOfExperience: json['yearsOfExperience'] as int,
      isNew: json['isNew'] as bool,
      isOnline: json['isOnline'] as bool,
      description: json['description'] as String,
      skills: List<String>.from(json['skills'] as List),
      socialMedias: (json['socialMedias'] as List)
          .map((sm) => SocialMedia.fromJson(sm as Map<String, dynamic>))
          .toList(),
      isFavorite: json['isFavorite'] as bool,
      completedProjects: json['completedProjects'] as int,
      location: json['location'] as String,
    );
  }

  @override
  String toString() {
    return 'Specialist(id: $id, name: $name, position: $position, company: $company)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Specialist && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

/// Modelo para redes sociais do especialista
class SocialMedia {
  final SocialMediaType type;
  final String url;
  final String username;

  const SocialMedia({
    required this.type,
    required this.url,
    required this.username,
  });

  Map<String, dynamic> toJson() {
    return {
      'type': type.name,
      'url': url,
      'username': username,
    };
  }

  factory SocialMedia.fromJson(Map<String, dynamic> json) {
    return SocialMedia(
      type: SocialMediaType.values.firstWhere(
        (type) => type.name == json['type'],
        orElse: () => SocialMediaType.other,
      ),
      url: json['url'] as String,
      username: json['username'] as String,
    );
  }
}

/// Tipos de redes sociais disponíveis
enum SocialMediaType {
  linkedin,
  twitter,
  github,
  behance,
  dribbble,
  instagram,
  website,
  other,
}

/// Extension para obter ícones das redes sociais
extension SocialMediaTypeIcon on SocialMediaType {
  String get iconName {
    switch (this) {
      case SocialMediaType.linkedin:
        return 'linkedin';
      case SocialMediaType.twitter:
        return 'twitter';
      case SocialMediaType.github:
        return 'github';
      case SocialMediaType.behance:
        return 'behance';
      case SocialMediaType.dribbble:
        return 'dribbble';
      case SocialMediaType.instagram:
        return 'instagram';
      case SocialMediaType.website:
        return 'web';
      case SocialMediaType.other:
        return 'link';
    }
  }
}