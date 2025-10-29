import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../themes/social_test_theme.dart';
import '../data/models/specialist.dart';
import '../data/mock_data_repository.dart';
import 'specialist_profile_page.dart';
import '../../posts/data/models/cooking_post.dart';
import '../../posts/data/cooking_posts_repository.dart';
import '../../posts/presentation/widgets/cooking_post_card.dart';
import '../../posts/presentation/pages/create_cooking_post_page.dart';

/// Tela principal de especialistas do SOCIAL TEST
/// Contém barra de pesquisa, lista horizontal de especialistas e feed de novidades
class SpecialistsMainPage extends StatefulWidget {
  const SpecialistsMainPage({super.key});

  @override
  State<SpecialistsMainPage> createState() => _SpecialistsMainPageState();
}

class _SpecialistsMainPageState extends State<SpecialistsMainPage> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  
  List<Specialist> _specialists = [];
  List<CookingPost> _cookingPosts = [];
  String _searchQuery = '';
  int _selectedBottomNavIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
    _searchController.addListener(_onSearchChanged);
  }

  void _loadData() {
    setState(() {
      _specialists = MockDataRepository.featuredSpecialists;
      _cookingPosts = CookingPostsRepository.getAllPosts();
    });
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text;
      _specialists = MockDataRepository.searchSpecialists(_searchQuery);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SocialTestTheme.pureWhite,
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // Header com search bar
            _buildSliverAppBar(),
            
            // Lista horizontal de especialistas em destaque
            SliverToBoxAdapter(
              child: _buildFeaturedSpecialists(),
            ),
            
            // Seção de posts culinários
            SliverToBoxAdapter(
              child: _buildCookingSection(),
            ),
            
            // Feed de posts de culinária
            _buildCookingPostsFeed(),
            
            // Espaçamento final
            const SliverToBoxAdapter(
              child: SizedBox(height: 100),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: _buildFloatingActionButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildSliverAppBar() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header com título e avatar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bom dia, Chef! �‍🍳',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: SocialTestTheme.mediumGray,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Explore a culinária',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: SocialTestTheme.darkGray,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: SocialTestTheme.lightBlue,
                      width: 2,
                    ),
                  ),
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400&h=400&fit=crop&crop=face',
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: SocialTestTheme.lightGray,
                        child: const Icon(
                          Icons.person,
                          color: SocialTestTheme.mediumGray,
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: SocialTestTheme.lightGray,
                        child: const Icon(
                          Icons.person,
                          color: SocialTestTheme.mediumGray,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Barra de pesquisa
            Container(
              height: 48,
              decoration: BoxDecoration(
                color: SocialTestTheme.lightGray,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Buscar receitas, chefs, ingredientes...',
                  hintStyle: TextStyle(
                    color: SocialTestTheme.mediumGray,
                    fontSize: 14,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: SocialTestTheme.mediumGray,
                    size: 20,
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            color: SocialTestTheme.mediumGray,
                            size: 20,
                          ),
                          onPressed: () {
                            _searchController.clear();
                          },
                        )
                      : const Icon(
                          Icons.tune_rounded,
                          color: SocialTestTheme.mediumGray,
                          size: 20,
                        ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedSpecialists() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Chefs em Destaque 👨‍🍳',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: SocialTestTheme.darkGray,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'View all',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: SocialTestTheme.primaryBlue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 16),
        
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _specialists.length,
            itemBuilder: (context, index) {
              final specialist = _specialists[index];
              return Padding(
                padding: EdgeInsets.only(right: index < _specialists.length - 1 ? 16 : 0),
                child: _buildSpecialistCard(specialist),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSpecialistCard(Specialist specialist) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => SpecialistProfilePage(specialist: specialist),
          ),
        );
      },
      child: Container(
        width: 200,
        decoration: BoxDecoration(
          color: SocialTestTheme.pureWhite,
          borderRadius: BorderRadius.circular(20),
          boxShadow: SocialTestTheme.softShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header com foto e badges
            Container(
              height: 120,
              padding: const EdgeInsets.all(16),
              child: Stack(
                children: [
                  // Foto do especialista
                  Center(
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: SocialTestTheme.lightBlue,
                          width: 3,
                        ),
                      ),
                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: specialist.avatarUrl,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: SocialTestTheme.lightGray,
                            child: const Icon(
                              Icons.person,
                              color: SocialTestTheme.mediumGray,
                              size: 32,
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: SocialTestTheme.lightGray,
                            child: const Icon(
                              Icons.person,
                              color: SocialTestTheme.mediumGray,
                              size: 32,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  // Badge "New" se aplicável
                  if (specialist.isNew)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: SocialTestTheme.accentYellow,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'NEW',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: SocialTestTheme.pureWhite,
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  
                  // Indicador online
                  if (specialist.isOnline)
                    Positioned(
                      bottom: 5,
                      right: 45,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: SocialTestTheme.successGreen,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: SocialTestTheme.pureWhite,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            
            // Informações do especialista
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    specialist.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: SocialTestTheme.darkGray,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  const SizedBox(height: 4),
                  
                  Text(
                    specialist.position,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: SocialTestTheme.primaryBlue,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  const SizedBox(height: 2),
                  
                  Text(
                    specialist.company,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: SocialTestTheme.mediumGray,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  const SizedBox(height: 12),
                  
                  // Rating e experiência
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: SocialTestTheme.accentYellow,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            specialist.rating.toString(),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: SocialTestTheme.darkGray,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '${specialist.yearsOfExperience}y exp',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: SocialTestTheme.mediumGray,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildCookingSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Últimos Posts 👨‍🍳',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: SocialTestTheme.darkGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          TextButton(
            onPressed: () {
              // Implementar filtros de posts
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.tune_rounded,
                  color: SocialTestTheme.primaryBlue,
                  size: 16,
                ),
                const SizedBox(width: 4),
                Text(
                  'Filtrar',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: SocialTestTheme.primaryBlue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCookingPostsFeed() {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final post = _cookingPosts[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CookingPostCard(
              post: post,
              onLike: () {
                setState(() {
                  final updatedPost = CookingPostsRepository.toggleLike(post.id);
                  final postIndex = _cookingPosts.indexWhere((p) => p.id == post.id);
                  if (postIndex >= 0) {
                    _cookingPosts[postIndex] = updatedPost;
                  }
                });
              },
              onComment: () {
                // Implementar comentários
                setState(() {
                  final updatedPost = CookingPostsRepository.addComment(post.id);
                  final postIndex = _cookingPosts.indexWhere((p) => p.id == post.id);
                  if (postIndex >= 0) {
                    _cookingPosts[postIndex] = updatedPost;
                  }
                });
              },
              onShare: () {
                // Implementar compartilhamento
                setState(() {
                  final updatedPost = CookingPostsRepository.sharePost(post.id);
                  final postIndex = _cookingPosts.indexWhere((p) => p.id == post.id);
                  if (postIndex >= 0) {
                    _cookingPosts[postIndex] = updatedPost;
                  }
                });
              },
              onBookmark: () {
                setState(() {
                  final updatedPost = CookingPostsRepository.toggleBookmark(post.id);
                  final postIndex = _cookingPosts.indexWhere((p) => p.id == post.id);
                  if (postIndex >= 0) {
                    _cookingPosts[postIndex] = updatedPost;
                  }
                });
              },
              onAuthorTap: () {
                // Implementar navegação para perfil do autor
              },
            ),
          );
        },
        childCount: _cookingPosts.length,
      ),
    );
  }



  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: SocialTestTheme.pureWhite,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.home_rounded, 'Home'),
              _buildNavItem(1, Icons.search_rounded, 'Search'),
              const SizedBox(width: 60), // Espaço para o FAB
              _buildNavItem(2, Icons.favorite_rounded, 'Favorites'),
              _buildNavItem(3, Icons.person_rounded, 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _selectedBottomNavIndex == index;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedBottomNavIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected 
                  ? SocialTestTheme.primaryBlue 
                  : SocialTestTheme.mediumGray,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isSelected 
                    ? SocialTestTheme.primaryBlue 
                    : SocialTestTheme.mediumGray,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            SocialTestTheme.primaryBlue,
            SocialTestTheme.accentBlue,
          ],
        ),
        shape: BoxShape.circle,
        boxShadow: SocialTestTheme.interactiveShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CreateCookingPostPage(),
              ),
            );
          },
          child: const Icon(
            Icons.add_rounded,
            color: SocialTestTheme.pureWhite,
            size: 28,
          ),
        ),
      ),
    );
  }
}