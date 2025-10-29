import 'models/specialist.dart';
import 'models/news_update.dart';

/// Repositório mock com dados fake para demonstração
/// Simula uma fonte de dados para especialistas e atualizações
class MockDataRepository {
  
  /// Lista de especialistas em destaque (dados fake para demo)
  static List<Specialist> get featuredSpecialists => [
    const Specialist(
      id: '1',
      name: 'Sarah Johnson',
      position: 'Senior UX Designer',
      company: 'Google',
      avatarUrl: 'https://images.unsplash.com/photo-1494790108755-2616b612b5e5?w=400&h=400&fit=crop&crop=face',
      rating: 4.9,
      yearsOfExperience: 8,
      isNew: true,
      isOnline: true,
      description: 'Passionate UX designer with 8+ years creating intuitive digital experiences. Specialized in mobile apps and web platforms, with a focus on accessibility and user research.',
      skills: ['UX Design', 'User Research', 'Prototyping', 'Figma', 'Adobe XD'],
      socialMedias: [
        SocialMedia(
          type: SocialMediaType.linkedin,
          url: 'https://linkedin.com/in/sarahjohnson',
          username: 'sarahjohnson',
        ),
        SocialMedia(
          type: SocialMediaType.dribbble,
          url: 'https://dribbble.com/sarahjohnson',
          username: 'sarahjohnson',
        ),
      ],
      isFavorite: false,
      completedProjects: 127,
      location: 'San Francisco, CA',
    ),
    
    const Specialist(
      id: '2',
      name: 'Marcus Chen',
      position: 'Full Stack Developer',
      company: 'Microsoft',
      avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400&h=400&fit=crop&crop=face',
      rating: 4.8,
      yearsOfExperience: 6,
      isNew: false,
      isOnline: true,
      description: 'Full-stack developer specializing in React, Node.js, and cloud architecture. Experience building scalable applications for enterprise clients.',
      skills: ['React', 'Node.js', 'TypeScript', 'AWS', 'Docker'],
      socialMedias: [
        SocialMedia(
          type: SocialMediaType.github,
          url: 'https://github.com/marcuschen',
          username: 'marcuschen',
        ),
        SocialMedia(
          type: SocialMediaType.linkedin,
          url: 'https://linkedin.com/in/marcuschen',
          username: 'marcuschen',
        ),
      ],
      isFavorite: true,
      completedProjects: 89,
      location: 'Seattle, WA',
    ),
    
    const Specialist(
      id: '3',
      name: 'Emily Rodriguez',
      position: 'Product Manager',
      company: 'Spotify',
      avatarUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400&h=400&fit=crop&crop=face',
      rating: 4.7,
      yearsOfExperience: 5,
      isNew: true,
      isOnline: false,
      description: 'Strategic product manager with expertise in music streaming and digital entertainment. Focused on user engagement and product growth.',
      skills: ['Product Strategy', 'Analytics', 'A/B Testing', 'Roadmapping', 'Agile'],
      socialMedias: [
        SocialMedia(
          type: SocialMediaType.linkedin,
          url: 'https://linkedin.com/in/emilyrodriguez',
          username: 'emilyrodriguez',
        ),
        SocialMedia(
          type: SocialMediaType.twitter,
          url: 'https://twitter.com/emilyrodriguez',
          username: 'emilyrodriguez',
        ),
      ],
      isFavorite: false,
      completedProjects: 45,
      location: 'Stockholm, Sweden',
    ),
    
    const Specialist(
      id: '4',
      name: 'David Kim',
      position: 'Data Scientist',
      company: 'Netflix',
      avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop&crop=face',
      rating: 4.9,
      yearsOfExperience: 7,
      isNew: false,
      isOnline: true,
      description: 'Senior data scientist specializing in machine learning and recommendation systems. Expert in Python, TensorFlow, and big data analytics.',
      skills: ['Machine Learning', 'Python', 'TensorFlow', 'SQL', 'Statistics'],
      socialMedias: [
        SocialMedia(
          type: SocialMediaType.github,
          url: 'https://github.com/davidkim',
          username: 'davidkim',
        ),
        SocialMedia(
          type: SocialMediaType.linkedin,
          url: 'https://linkedin.com/in/davidkim',
          username: 'davidkim',
        ),
      ],
      isFavorite: true,
      completedProjects: 73,
      location: 'Los Gatos, CA',
    ),
    
    const Specialist(
      id: '5',
      name: 'Ana Silva',
      position: 'Mobile Developer',
      company: 'Uber',
      avatarUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&h=400&fit=crop&crop=face',
      rating: 4.6,
      yearsOfExperience: 4,
      isNew: true,
      isOnline: true,
      description: 'Flutter and React Native developer passionate about creating beautiful mobile experiences. Focus on performance and user interface design.',
      skills: ['Flutter', 'React Native', 'Dart', 'JavaScript', 'Firebase'],
      socialMedias: [
        SocialMedia(
          type: SocialMediaType.github,
          url: 'https://github.com/anasilva',
          username: 'anasilva',
        ),
        SocialMedia(
          type: SocialMediaType.twitter,
          url: 'https://twitter.com/anasilva',
          username: 'anasilva',
        ),
      ],
      isFavorite: false,
      completedProjects: 56,
      location: 'São Paulo, Brazil',
    ),
  ];

  /// Lista de atualizações do feed (dados fake para demo)
  static List<NewsUpdate> get newsUpdates => [
    NewsUpdate(
      id: '1',
      specialistId: '1',
      specialistName: 'Sarah Johnson',
      specialistPosition: 'Senior UX Designer',
      specialistCompany: 'Google',
      specialistAvatarUrl: 'https://images.unsplash.com/photo-1494790108755-2616b612b5e5?w=400&h=400&fit=crop&crop=face',
      content: 'Just finished designing a new onboarding flow that increased user conversion by 35%! Excited to share what we learned about user psychology.',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      type: NewsUpdateType.achievement,
      likesCount: 24,
      commentsCount: 8,
      isLiked: false,
      attachmentUrls: [],
    ),
    
    NewsUpdate(
      id: '2',
      specialistId: '2',
      specialistName: 'Marcus Chen',
      specialistPosition: 'Full Stack Developer',
      specialistCompany: 'Microsoft',
      specialistAvatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400&h=400&fit=crop&crop=face',
      content: 'Working on a new microservices architecture that will help us scale to 10M+ users. The power of distributed systems never ceases to amaze me!',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      type: NewsUpdateType.projectUpdate,
      likesCount: 18,
      commentsCount: 12,
      isLiked: true,
      attachmentUrls: [],
    ),
    
    NewsUpdate(
      id: '3',
      specialistId: '4',
      specialistName: 'David Kim',
      specialistPosition: 'Data Scientist',
      specialistCompany: 'Netflix',
      specialistAvatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop&crop=face',
      content: 'Our recommendation algorithm just hit a new milestone - 94% accuracy rate! Machine learning continues to push the boundaries of personalization.',
      timestamp: DateTime.now().subtract(const Duration(hours: 8)),
      type: NewsUpdateType.achievement,
      likesCount: 42,
      commentsCount: 15,
      isLiked: false,
      attachmentUrls: [],
    ),
    
    NewsUpdate(
      id: '4',
      specialistId: '3',
      specialistName: 'Emily Rodriguez',
      specialistPosition: 'Product Manager',
      specialistCompany: 'Spotify',
      specialistAvatarUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400&h=400&fit=crop&crop=face',
      content: 'Reflecting on the importance of user feedback in product development. Our latest feature release was shaped entirely by community insights.',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      type: NewsUpdateType.thought,
      likesCount: 31,
      commentsCount: 9,
      isLiked: true,
      attachmentUrls: [],
    ),
    
    NewsUpdate(
      id: '5',
      specialistId: '5',
      specialistName: 'Ana Silva',
      specialistPosition: 'Mobile Developer',
      specialistCompany: 'Uber',
      specialistAvatarUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&h=400&fit=crop&crop=face',
      content: 'Just launched our new Flutter app with some amazing performance improvements. Frame rate increased by 40% compared to the previous version!',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      type: NewsUpdateType.projectUpdate,
      likesCount: 27,
      commentsCount: 6,
      isLiked: false,
      attachmentUrls: [],
    ),
  ];

  /// Busca especialistas por termo de pesquisa
  static List<Specialist> searchSpecialists(String query) {
    if (query.isEmpty) return featuredSpecialists;
    
    final lowercaseQuery = query.toLowerCase();
    return featuredSpecialists.where((specialist) {
      return specialist.name.toLowerCase().contains(lowercaseQuery) ||
             specialist.position.toLowerCase().contains(lowercaseQuery) ||
             specialist.company.toLowerCase().contains(lowercaseQuery) ||
             specialist.skills.any((skill) => 
               skill.toLowerCase().contains(lowercaseQuery));
    }).toList();
  }

  /// Obtém um especialista por ID
  static Specialist? getSpecialistById(String id) {
    try {
      return featuredSpecialists.firstWhere((specialist) => specialist.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Alterna o status de favorito de um especialista
  static Specialist toggleFavorite(String specialistId) {
    final specialist = getSpecialistById(specialistId);
    if (specialist != null) {
      return specialist.copyWith(isFavorite: !specialist.isFavorite);
    }
    throw Exception('Specialist not found');
  }

  /// Obtém especialistas favoritos
  static List<Specialist> get favoriteSpecialists {
    return featuredSpecialists.where((specialist) => specialist.isFavorite).toList();
  }

  /// Obtém especialistas online
  static List<Specialist> get onlineSpecialists {
    return featuredSpecialists.where((specialist) => specialist.isOnline).toList();
  }

  /// Obtém novos especialistas
  static List<Specialist> get newSpecialists {
    return featuredSpecialists.where((specialist) => specialist.isNew).toList();
  }

  /// Simula curtir/descurtir uma atualização
  static NewsUpdate toggleLike(String updateId) {
    final update = newsUpdates.firstWhere((update) => update.id == updateId);
    final newLikesCount = update.isLiked ? update.likesCount - 1 : update.likesCount + 1;
    return update.copyWith(
      isLiked: !update.isLiked,
      likesCount: newLikesCount,
    );
  }
}