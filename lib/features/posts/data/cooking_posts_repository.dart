import 'models/cooking_post.dart';

/// Repositório mock com posts de culinária para a rede social SOCIAL TEST
/// Simula uma base de dados com posts de chefs e entusiastas da cozinha
class CookingPostsRepository {
  
  /// Lista de posts de culinária (dados mock)
  static List<CookingPost> get cookingPosts => [
    
    // Post 1 - Receita de Risotto
    CookingPost(
      id: 'post_001',
      authorId: 'chef_001',
      authorName: 'Isabella Romano',
      authorTitle: 'Chef Italiana',
      authorAvatarUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&h=400&fit=crop&crop=face',
      isVerified: true,
      content: '''🍚 Risotto de Cogumelos Porcini - a receita secreta da minha nonna!

O segredo está no caldo quente e na paciência para mexer sempre. Usei cogumelos porcini frescos que trouxe diretamente da Toscana. O resultado? Cremoso e saboroso como deve ser! 

Dica especial: adicione o vinho branco bem devagar e deixe evaporar completamente antes de adicionar o caldo. Mantecatura no final é fundamental! 👨‍🍳''',
      imageUrls: [
        'https://images.unsplash.com/photo-1476124369491-e7addf5db371?w=800&h=600&fit=crop',
        'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=800&h=600&fit=crop',
      ],
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      type: CookingPostType.recipe,
      likesCount: 127,
      commentsCount: 23,
      sharesCount: 18,
      isLiked: false,
      isBookmarked: true,
      tags: ['italiana', 'risotto', 'cogumelos', 'comfort-food'],
      difficulty: CookingDifficulty.medium,
      prepTimeMinutes: 45,
      servings: 4,
    ),

    // Post 2 - Dica de Técnica
    CookingPost(
      id: 'post_002',
      authorId: 'chef_002',
      authorName: 'André Silva',
      authorTitle: 'Chef Pâtissier',
      authorAvatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop&crop=face',
      isVerified: true,
      content: '''🥧 DICA PROFISSIONAL: Como fazer a massa podre perfeita!

Depois de 15 anos fazendo doces, essa é a técnica que nunca falha:

1️⃣ Manteiga gelada é FUNDAMENTAL
2️⃣ Não trabalhe demais a massa
3️⃣ Descanse na geladeira por pelo menos 30min
4️⃣ Abra entre dois plásticos

O resultado? Massa crocante e que não encolhe no forno! Quem mais tem dificuldade com massa podre? 🙋‍♂️''',
      imageUrls: [
        'https://images.unsplash.com/photo-1571115764595-644a1f56a55c?w=800&h=600&fit=crop',
      ],
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      type: CookingPostType.tip,
      likesCount: 89,
      commentsCount: 34,
      sharesCount: 42,
      isLiked: true,
      isBookmarked: false,
      tags: ['patisserie', 'massa', 'técnica', 'dicas'],
      difficulty: null,
      prepTimeMinutes: null,
      servings: null,
    ),

    // Post 3 - Conquista Pessoal
    CookingPost(
      id: 'post_003',
      authorId: 'home_003',
      authorName: 'Marina Costa',
      authorTitle: 'Home Cook Apaixonada',
      authorAvatarUrl: 'https://images.unsplash.com/photo-1494790108755-2616b612b5e5?w=400&h=400&fit=crop&crop=face',
      isVerified: false,
      content: '''🎉 CONSEGUI!!! Depois de 5 tentativas, finalmente acertei o pão de fermentação natural!

A massa cresceu lindamente e a casca ficou crocante perfeita! Foram 3 dias alimentando o fermento e valeu cada segundo de espera! 

Obrigada a todos que deram dicas nos comentários dos meus posts anteriores. A comunidade aqui é incrível! ❤️

Próximo desafio: croissants! Quem tem coragem? 😅''',
      imageUrls: [
        'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=800&h=600&fit=crop',
        'https://images.unsplash.com/photo-1586444248902-2f64eddc13df?w=800&h=600&fit=crop',
      ],
      timestamp: DateTime.now().subtract(const Duration(hours: 8)),
      type: CookingPostType.achievement,
      likesCount: 156,
      commentsCount: 41,
      sharesCount: 12,
      isLiked: true,
      isBookmarked: false,
      tags: ['fermentação-natural', 'pães', 'conquista', 'home-baker'],
      difficulty: CookingDifficulty.hard,
      prepTimeMinutes: 4320, // 3 dias
      servings: 8,
    ),

    // Post 4 - Review de Restaurante
    CookingPost(
      id: 'post_004',
      authorId: 'foodie_004',
      authorName: 'Carlos Mendes',
      authorTitle: 'Food Blogger',
      authorAvatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400&h=400&fit=crop&crop=face',
      isVerified: false,
      content: '''⭐⭐⭐⭐⭐ EXPERIÊNCIA INCRÍVEL no Akira Sushi!

Acabei de sair de lá e precisava compartilhar! O omakase de 12 tempos foi uma viagem sensorial. Cada peça uma obra de arte.

Destaque para:
🍣 Chu-toro que derretia na boca
🦐 Camarão doce perfeito
🐟 Salmão com toque de maçarico

Chef Akira é um mestre! Atendimento impecável e ambiente acolhedor. Vale cada centavo dos R\$180.

Já estou planejando voltar! Quem mais já foi? 🍶''',
      imageUrls: [
        'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=800&h=600&fit=crop',
        'https://images.unsplash.com/photo-1553621042-f6e147245754?w=800&h=600&fit=crop',
        'https://images.unsplash.com/photo-1582450871169-bb28682bc5cd?w=800&h=600&fit=crop',
      ],
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      type: CookingPostType.review,
      likesCount: 73,
      commentsCount: 19,
      sharesCount: 8,
      isLiked: false,
      isBookmarked: true,
      tags: ['sushi', 'omakase', 'japonesa', 'review', 'sp'],
      difficulty: null,
      prepTimeMinutes: null,
      servings: null,
    ),

    // Post 5 - Ingrediente em Destaque
    CookingPost(
      id: 'post_005',
      authorId: 'chef_005',
      authorName: 'Fernanda Lima',
      authorTitle: 'Chef Vegana',
      authorAvatarUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400&h=400&fit=crop&crop=face',
      isVerified: true,
      content: '''🥥 INGREDIENTE DA SEMANA: Leite de coco artesanal! 

Galera, parem de comprar leite de coco industrializado! É muito fácil fazer em casa e o sabor não tem comparação!

Receita express:
- 1 coco seco ralado
- 2 xícaras de água quente
- Bater no liquidificador 3min
- Coar em pano limpo

Uso em:
✅ Curries tailandeses
✅ Moquecas baianas  
✅ Doces veganos
✅ Smoothies tropicais

Dura até 3 dias na geladeira! Quem vai tentar? 🌱''',
      imageUrls: [
        'https://images.unsplash.com/photo-1520301255226-bf5f144451c1?w=800&h=600&fit=crop',
      ],
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      type: CookingPostType.ingredient,
      likesCount: 94,
      commentsCount: 27,
      sharesCount: 33,
      isLiked: true,
      isBookmarked: true,
      tags: ['vegano', 'coco', 'artesanal', 'ingrediente', 'natural'],
      difficulty: CookingDifficulty.easy,
      prepTimeMinutes: 15,
      servings: null,
    ),

  ];

  /// Obtém todos os posts ordenados por data (mais recentes primeiro)
  static List<CookingPost> getAllPosts() {
    final posts = List<CookingPost>.from(cookingPosts);
    posts.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return posts;
  }

  /// Busca posts por conteúdo, tags ou autor
  static List<CookingPost> searchPosts(String query) {
    if (query.isEmpty) return getAllPosts();
    
    final lowercaseQuery = query.toLowerCase();
    return cookingPosts.where((post) {
      return post.content.toLowerCase().contains(lowercaseQuery) ||
             post.authorName.toLowerCase().contains(lowercaseQuery) ||
             post.tags.any((tag) => tag.toLowerCase().contains(lowercaseQuery)) ||
             post.type.displayName.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  /// Obtém posts por tipo
  static List<CookingPost> getPostsByType(CookingPostType type) {
    return cookingPosts.where((post) => post.type == type).toList();
  }

  /// Obtém posts favoritados
  static List<CookingPost> getBookmarkedPosts() {
    return cookingPosts.where((post) => post.isBookmarked).toList();
  }

  /// Obtém posts por tag
  static List<CookingPost> getPostsByTag(String tag) {
    return cookingPosts.where((post) => 
      post.tags.any((postTag) => postTag.toLowerCase() == tag.toLowerCase())
    ).toList();
  }

  /// Obtém post por ID
  static CookingPost? getPostById(String id) {
    try {
      return cookingPosts.firstWhere((post) => post.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Alterna o like de um post
  static CookingPost toggleLike(String postId) {
    final post = getPostById(postId);
    if (post != null) {
      final newLikesCount = post.isLiked ? post.likesCount - 1 : post.likesCount + 1;
      return post.copyWith(
        isLiked: !post.isLiked,
        likesCount: newLikesCount,
      );
    }
    throw Exception('Post não encontrado');
  }

  /// Alterna o bookmark de um post
  static CookingPost toggleBookmark(String postId) {
    final post = getPostById(postId);
    if (post != null) {
      return post.copyWith(isBookmarked: !post.isBookmarked);
    }
    throw Exception('Post não encontrado');
  }

  /// Simula adicionar um comentário
  static CookingPost addComment(String postId) {
    final post = getPostById(postId);
    if (post != null) {
      return post.copyWith(commentsCount: post.commentsCount + 1);
    }
    throw Exception('Post não encontrado');
  }

  /// Simula compartilhar um post
  static CookingPost sharePost(String postId) {
    final post = getPostById(postId);
    if (post != null) {
      return post.copyWith(sharesCount: post.sharesCount + 1);
    }
    throw Exception('Post não encontrado');
  }

  /// Obtém tags mais populares
  static List<String> getPopularTags() {
    final tagCounts = <String, int>{};
    
    for (final post in cookingPosts) {
      for (final tag in post.tags) {
        tagCounts[tag] = (tagCounts[tag] ?? 0) + 1;
      }
    }
    
    final sortedTags = tagCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    
    return sortedTags.take(10).map((entry) => entry.key).toList();
  }

  /// Obtém estatísticas gerais
  static Map<String, dynamic> getStats() {
    return {
      'totalPosts': cookingPosts.length,
      'totalLikes': cookingPosts.fold(0, (sum, post) => sum + post.likesCount),
      'totalComments': cookingPosts.fold(0, (sum, post) => sum + post.commentsCount),
      'verifiedChefs': cookingPosts.where((post) => post.isVerified).length,
      'popularTags': getPopularTags(),
    };
  }
}