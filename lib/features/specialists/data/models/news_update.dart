/// Modelo de dados para uma atualização/novidade no feed
/// Representa um post ou atualização de status de um especialista
class NewsUpdate {
  final String id;
  final String specialistId;
  final String specialistName;
  final String specialistPosition;
  final String specialistCompany;
  final String specialistAvatarUrl;
  final String content;
  final DateTime timestamp;
  final NewsUpdateType type;
  final int likesCount;
  final int commentsCount;
  final bool isLiked;
  final List<String> attachmentUrls;

  const NewsUpdate({
    required this.id,
    required this.specialistId,
    required this.specialistName,
    required this.specialistPosition,
    required this.specialistCompany,
    required this.specialistAvatarUrl,
    required this.content,
    required this.timestamp,
    required this.type,
    required this.likesCount,
    required this.commentsCount,
    required this.isLiked,
    required this.attachmentUrls,
  });

  /// Cria uma cópia da atualização com valores modificados
  NewsUpdate copyWith({
    String? id,
    String? specialistId,
    String? specialistName,
    String? specialistPosition,
    String? specialistCompany,
    String? specialistAvatarUrl,
    String? content,
    DateTime? timestamp,
    NewsUpdateType? type,
    int? likesCount,
    int? commentsCount,
    bool? isLiked,
    List<String>? attachmentUrls,
  }) {
    return NewsUpdate(
      id: id ?? this.id,
      specialistId: specialistId ?? this.specialistId,
      specialistName: specialistName ?? this.specialistName,
      specialistPosition: specialistPosition ?? this.specialistPosition,
      specialistCompany: specialistCompany ?? this.specialistCompany,
      specialistAvatarUrl: specialistAvatarUrl ?? this.specialistAvatarUrl,
      content: content ?? this.content,
      timestamp: timestamp ?? this.timestamp,
      type: type ?? this.type,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      isLiked: isLiked ?? this.isLiked,
      attachmentUrls: attachmentUrls ?? this.attachmentUrls,
    );
  }

  /// Converte a atualização para Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'specialistId': specialistId,
      'specialistName': specialistName,
      'specialistPosition': specialistPosition,
      'specialistCompany': specialistCompany,
      'specialistAvatarUrl': specialistAvatarUrl,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'type': type.name,
      'likesCount': likesCount,
      'commentsCount': commentsCount,
      'isLiked': isLiked,
      'attachmentUrls': attachmentUrls,
    };
  }

  /// Cria uma atualização a partir de Map
  factory NewsUpdate.fromJson(Map<String, dynamic> json) {
    return NewsUpdate(
      id: json['id'] as String,
      specialistId: json['specialistId'] as String,
      specialistName: json['specialistName'] as String,
      specialistPosition: json['specialistPosition'] as String,
      specialistCompany: json['specialistCompany'] as String,
      specialistAvatarUrl: json['specialistAvatarUrl'] as String,
      content: json['content'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      type: NewsUpdateType.values.firstWhere(
        (type) => type.name == json['type'],
        orElse: () => NewsUpdateType.post,
      ),
      likesCount: json['likesCount'] as int,
      commentsCount: json['commentsCount'] as int,
      isLiked: json['isLiked'] as bool,
      attachmentUrls: List<String>.from(json['attachmentUrls'] as List),
    );
  }

  /// Retorna o tempo decorrido desde a publicação em formato amigável
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 7) {
      return '${difference.inDays ~/ 7}w ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'now';
    }
  }

  @override
  String toString() {
    return 'NewsUpdate(id: $id, specialistName: $specialistName, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NewsUpdate && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

/// Tipos de atualizações no feed
enum NewsUpdateType {
  post,           // Post comum
  achievement,    // Conquista/certificação
  projectUpdate,  // Atualização de projeto
  announcement,   // Anúncio
  jobChange,      // Mudança de emprego
  thought,        // Reflexão/pensamento
}

/// Extension para obter descrições dos tipos de atualização
extension NewsUpdateTypeDescription on NewsUpdateType {
  String get description {
    switch (this) {
      case NewsUpdateType.post:
        return 'shared a post';
      case NewsUpdateType.achievement:
        return 'earned an achievement';
      case NewsUpdateType.projectUpdate:
        return 'updated a project';
      case NewsUpdateType.announcement:
        return 'made an announcement';
      case NewsUpdateType.jobChange:
        return 'changed job';
      case NewsUpdateType.thought:
        return 'shared a thought';
    }
  }

  String get icon {
    switch (this) {
      case NewsUpdateType.post:
        return '📝';
      case NewsUpdateType.achievement:
        return '🏆';
      case NewsUpdateType.projectUpdate:
        return '🚀';
      case NewsUpdateType.announcement:
        return '📢';
      case NewsUpdateType.jobChange:
        return '💼';
      case NewsUpdateType.thought:
        return '💭';
    }
  }
}