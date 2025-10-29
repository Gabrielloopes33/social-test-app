/// Modelo de dados para posts de culinária na rede social SOCIAL TEST
/// Representa um post compartilhado por chefs e entusiastas da cozinha
class CookingPost {
  final String id;
  final String authorId;
  final String authorName;
  final String authorTitle; // Ex: "Chef Executivo", "Home Cook", "Confeiteira"
  final String authorAvatarUrl;
  final bool isVerified; // Se é um chef verificado
  final String content;
  final List<String> imageUrls;
  final DateTime timestamp;
  final CookingPostType type;
  final int likesCount;
  final int commentsCount;
  final int sharesCount;
  final bool isLiked;
  final bool isBookmarked;
  final List<String> tags; // Ex: ["italiana", "vegano", "sobremesa"]
  final String? recipeId; // Se o post tem uma receita completa
  final CookingDifficulty? difficulty;
  final int? prepTimeMinutes;
  final int? servings;

  const CookingPost({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.authorTitle,
    required this.authorAvatarUrl,
    required this.isVerified,
    required this.content,
    required this.imageUrls,
    required this.timestamp,
    required this.type,
    required this.likesCount,
    required this.commentsCount,
    required this.sharesCount,
    required this.isLiked,
    required this.isBookmarked,
    required this.tags,
    this.recipeId,
    this.difficulty,
    this.prepTimeMinutes,
    this.servings,
  });

  /// Cria uma cópia do post com valores atualizados
  CookingPost copyWith({
    String? id,
    String? authorId,
    String? authorName,
    String? authorTitle,
    String? authorAvatarUrl,
    bool? isVerified,
    String? content,
    List<String>? imageUrls,
    DateTime? timestamp,
    CookingPostType? type,
    int? likesCount,
    int? commentsCount,
    int? sharesCount,
    bool? isLiked,
    bool? isBookmarked,
    List<String>? tags,
    String? recipeId,
    CookingDifficulty? difficulty,
    int? prepTimeMinutes,
    int? servings,
  }) {
    return CookingPost(
      id: id ?? this.id,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      authorTitle: authorTitle ?? this.authorTitle,
      authorAvatarUrl: authorAvatarUrl ?? this.authorAvatarUrl,
      isVerified: isVerified ?? this.isVerified,
      content: content ?? this.content,
      imageUrls: imageUrls ?? this.imageUrls,
      timestamp: timestamp ?? this.timestamp,
      type: type ?? this.type,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      sharesCount: sharesCount ?? this.sharesCount,
      isLiked: isLiked ?? this.isLiked,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      tags: tags ?? this.tags,
      recipeId: recipeId ?? this.recipeId,
      difficulty: difficulty ?? this.difficulty,
      prepTimeMinutes: prepTimeMinutes ?? this.prepTimeMinutes,
      servings: servings ?? this.servings,
    );
  }

  /// Converte o post para Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'authorId': authorId,
      'authorName': authorName,
      'authorTitle': authorTitle,
      'authorAvatarUrl': authorAvatarUrl,
      'isVerified': isVerified,
      'content': content,
      'imageUrls': imageUrls,
      'timestamp': timestamp.toIso8601String(),
      'type': type.name,
      'likesCount': likesCount,
      'commentsCount': commentsCount,
      'sharesCount': sharesCount,
      'isLiked': isLiked,
      'isBookmarked': isBookmarked,
      'tags': tags,
      'recipeId': recipeId,
      'difficulty': difficulty?.name,
      'prepTimeMinutes': prepTimeMinutes,
      'servings': servings,
    };
  }

  /// Cria um post a partir de Map
  factory CookingPost.fromJson(Map<String, dynamic> json) {
    return CookingPost(
      id: json['id'] as String,
      authorId: json['authorId'] as String,
      authorName: json['authorName'] as String,
      authorTitle: json['authorTitle'] as String,
      authorAvatarUrl: json['authorAvatarUrl'] as String,
      isVerified: json['isVerified'] as bool,
      content: json['content'] as String,
      imageUrls: List<String>.from(json['imageUrls'] as List),
      timestamp: DateTime.parse(json['timestamp'] as String),
      type: CookingPostType.values.firstWhere(
        (type) => type.name == json['type'],
        orElse: () => CookingPostType.recipe,
      ),
      likesCount: json['likesCount'] as int,
      commentsCount: json['commentsCount'] as int,
      sharesCount: json['sharesCount'] as int,
      isLiked: json['isLiked'] as bool,
      isBookmarked: json['isBookmarked'] as bool,
      tags: List<String>.from(json['tags'] as List),
      recipeId: json['recipeId'] as String?,
      difficulty: json['difficulty'] != null
          ? CookingDifficulty.values.firstWhere(
              (d) => d.name == json['difficulty'],
              orElse: () => CookingDifficulty.medium,
            )
          : null,
      prepTimeMinutes: json['prepTimeMinutes'] as int?,
      servings: json['servings'] as int?,
    );
  }

  /// Retorna o tempo decorrido desde a publicação em formato amigável
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 7) {
      return '${difference.inDays ~/ 7}sem';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}min';
    } else {
      return 'agora';
    }
  }

  /// Retorna a string de tempo de preparo formatada
  String get formattedPrepTime {
    if (prepTimeMinutes == null) return '';
    if (prepTimeMinutes! < 60) {
      return '${prepTimeMinutes}min';
    } else {
      final hours = prepTimeMinutes! ~/ 60;
      final minutes = prepTimeMinutes! % 60;
      return minutes > 0 ? '${hours}h${minutes}min' : '${hours}h';
    }
  }

  @override
  String toString() {
    return 'CookingPost(id: $id, authorName: $authorName, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CookingPost && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

/// Tipos de posts de culinária
enum CookingPostType {
  recipe,        // Receita completa
  tip,           // Dica de cozinha
  review,        // Review de restaurante/produto
  achievement,   // Conquista culinária
  question,      // Pergunta para comunidade
  inspiration,   // Inspiração/foto de prato
  technique,     // Técnica culinária
  ingredient,    // Destaque de ingrediente
}

/// Dificuldade da receita
enum CookingDifficulty {
  easy,    // Fácil
  medium,  // Médio
  hard,    // Difícil
}

/// Extensions para obter descrições e ícones
extension CookingPostTypeExtension on CookingPostType {
  String get displayName {
    switch (this) {
      case CookingPostType.recipe:
        return 'Receita';
      case CookingPostType.tip:
        return 'Dica';
      case CookingPostType.review:
        return 'Review';
      case CookingPostType.achievement:
        return 'Conquista';
      case CookingPostType.question:
        return 'Pergunta';
      case CookingPostType.inspiration:
        return 'Inspiração';
      case CookingPostType.technique:
        return 'Técnica';
      case CookingPostType.ingredient:
        return 'Ingrediente';
    }
  }

  String get emoji {
    switch (this) {
      case CookingPostType.recipe:
        return '📝';
      case CookingPostType.tip:
        return '💡';
      case CookingPostType.review:
        return '⭐';
      case CookingPostType.achievement:
        return '🏆';
      case CookingPostType.question:
        return '❓';
      case CookingPostType.inspiration:
        return '✨';
      case CookingPostType.technique:
        return '🔪';
      case CookingPostType.ingredient:
        return '🥕';
    }
  }
}

extension CookingDifficultyExtension on CookingDifficulty {
  String get displayName {
    switch (this) {
      case CookingDifficulty.easy:
        return 'Fácil';
      case CookingDifficulty.medium:
        return 'Médio';
      case CookingDifficulty.hard:
        return 'Difícil';
    }
  }

  String get emoji {
    switch (this) {
      case CookingDifficulty.easy:
        return '🟢';
      case CookingDifficulty.medium:
        return '🟡';
      case CookingDifficulty.hard:
        return '🔴';
    }
  }
}