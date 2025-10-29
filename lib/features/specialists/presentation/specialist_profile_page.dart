import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../themes/social_test_theme.dart';
import '../data/models/specialist.dart';

/// Tela de perfil detalhado do especialista
/// Exibe informações completas, descrição, skills e botões de ação
class SpecialistProfilePage extends StatefulWidget {
  final Specialist specialist;

  const SpecialistProfilePage({
    super.key,
    required this.specialist,
  });

  @override
  State<SpecialistProfilePage> createState() => _SpecialistProfilePageState();
}

class _SpecialistProfilePageState extends State<SpecialistProfilePage> {
  late bool _isFavorite;
  final ScrollController _scrollController = ScrollController();
  double _appBarOpacity = 0.0;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.specialist.isFavorite;
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    const offset = 200.0;
    final opacity = (_scrollController.offset / offset).clamp(0.0, 1.0);
    if (opacity != _appBarOpacity) {
      setState(() {
        _appBarOpacity = opacity;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SocialTestTheme.lightGray,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // AppBar dinâmico com imagem
          _buildSliverAppBar(),
          
          // Conteúdo principal
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildProfileHeader(),
                _buildProfileInfo(),
                _buildSkillsSection(),
                _buildActionButtons(),
                _buildSocialMedia(),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      elevation: 0,
      backgroundColor: SocialTestTheme.pureWhite.withOpacity(_appBarOpacity),
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: SocialTestTheme.pureWhite.withOpacity(0.9),
          shape: BoxShape.circle,
        ),
        child: IconButton(
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: SocialTestTheme.darkGray,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: SocialTestTheme.pureWhite.withOpacity(0.9),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(
              _isFavorite ? Icons.bookmark : Icons.bookmark_border,
              color: _isFavorite 
                  ? SocialTestTheme.accentYellow 
                  : SocialTestTheme.darkGray,
            ),
            onPressed: () {
              setState(() {
                _isFavorite = !_isFavorite;
              });
            },
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Background gradient
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    SocialTestTheme.lightBlue,
                    SocialTestTheme.pureWhite,
                  ],
                ),
              ),
            ),
            
            // Decorative shapes
            Positioned(
              top: 50,
              right: -50,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: SocialTestTheme.primaryBlue.withOpacity(0.1),
                ),
              ),
            ),
            
            Positioned(
              bottom: 50,
              left: -30,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: SocialTestTheme.accentBlue.withOpacity(0.08),
                ),
              ),
            ),
            
            // Avatar centralizado
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Hero(
                    tag: 'avatar-${widget.specialist.id}',
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: SocialTestTheme.pureWhite,
                          width: 4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: widget.specialist.avatarUrl,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: SocialTestTheme.lightGray,
                            child: const Icon(
                              Icons.person,
                              color: SocialTestTheme.mediumGray,
                              size: 48,
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: SocialTestTheme.lightGray,
                            child: const Icon(
                              Icons.person,
                              color: SocialTestTheme.mediumGray,
                              size: 48,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  // Status online
                  if (widget.specialist.isOnline)
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: SocialTestTheme.successGreen,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: SocialTestTheme.pureWhite,
                            width: 3,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      color: SocialTestTheme.pureWhite,
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Column(
        children: [
          // Nome e posição
          Text(
            widget.specialist.name,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: SocialTestTheme.darkGray,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 8),
          
          Text(
            widget.specialist.position,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: SocialTestTheme.primaryBlue,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 4),
          
          Text(
            widget.specialist.company,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: SocialTestTheme.mediumGray,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildProfileInfo() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: SocialTestTheme.pureWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: SocialTestTheme.softShadow,
      ),
      child: Column(
        children: [
          // Estatísticas em linha
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatItem(
                icon: Icons.star_rounded,
                value: widget.specialist.rating.toString(),
                label: 'Rating',
                color: SocialTestTheme.accentYellow,
              ),
              _buildStatDivider(),
              _buildStatItem(
                icon: Icons.work_rounded,
                value: '${widget.specialist.yearsOfExperience}',
                label: 'Years',
                color: SocialTestTheme.primaryBlue,
              ),
              _buildStatDivider(),
              _buildStatItem(
                icon: Icons.assignment_turned_in_rounded,
                value: '${widget.specialist.completedProjects}',
                label: 'Projects',
                color: SocialTestTheme.successGreen,
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Localização
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.location_on_rounded,
                color: SocialTestTheme.mediumGray,
                size: 16,
              ),
              const SizedBox(width: 4),
              Text(
                widget.specialist.location,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: SocialTestTheme.mediumGray,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Badges
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.specialist.isNew)
                _buildBadge('NEW', SocialTestTheme.accentYellow),
              if (widget.specialist.isNew && widget.specialist.isOnline)
                const SizedBox(width: 8),
              if (widget.specialist.isOnline)
                _buildBadge('ONLINE', SocialTestTheme.successGreen),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Descrição
          Text(
            'About',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: SocialTestTheme.darkGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: 12),
          
          Text(
            widget.specialist.description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: SocialTestTheme.mediumGray,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          color: color,
          size: 24,
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: SocialTestTheme.darkGray,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: SocialTestTheme.mediumGray,
          ),
        ),
      ],
    );
  }

  Widget _buildStatDivider() {
    return Container(
      width: 1,
      height: 40,
      color: SocialTestTheme.lightGray,
    );
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: SocialTestTheme.pureWhite,
          fontWeight: FontWeight.w700,
          fontSize: 10,
        ),
      ),
    );
  }

  Widget _buildSkillsSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: SocialTestTheme.pureWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: SocialTestTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Skills & Expertise',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: SocialTestTheme.darkGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: 16),
          
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.specialist.skills.map((skill) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: SocialTestTheme.lightBlue,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  skill,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: SocialTestTheme.primaryBlue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: SocialTestTheme.pureWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: SocialTestTheme.softShadow,
      ),
      child: Column(
        children: [
          // Botão principal - Send Message
          Container(
            width: double.infinity,
            height: 52,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  SocialTestTheme.primaryBlue,
                  SocialTestTheme.accentBlue,
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: SocialTestTheme.interactiveShadow,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  // Implementar envio de mensagem
                },
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.message_rounded,
                        color: SocialTestTheme.pureWhite,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Send Message',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: SocialTestTheme.pureWhite,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Botões secundários em linha
          Row(
            children: [
              Expanded(
                child: _buildSecondaryButton(
                  icon: Icons.phone_rounded,
                  label: 'Call',
                  onTap: () {
                    // Implementar chamada
                  },
                ),
              ),
              
              const SizedBox(width: 12),
              
              Expanded(
                child: _buildSecondaryButton(
                  icon: Icons.videocam_rounded,
                  label: 'Video Call',
                  onTap: () {
                    // Implementar videochamada
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSecondaryButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        border: Border.all(
          color: SocialTestTheme.primaryBlue,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: SocialTestTheme.primaryBlue,
                  size: 18,
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: SocialTestTheme.primaryBlue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialMedia() {
    if (widget.specialist.socialMedias.isEmpty) return const SizedBox.shrink();
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: SocialTestTheme.pureWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: SocialTestTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Connect on Social Media',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: SocialTestTheme.darkGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: 16),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: widget.specialist.socialMedias.map((social) {
              return _buildSocialButton(social);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButton(SocialMedia social) {
    IconData icon;
    Color color;
    
    switch (social.type) {
      case SocialMediaType.linkedin:
        icon = Icons.business_rounded;
        color = const Color(0xFF0A66C2);
        break;
      case SocialMediaType.twitter:
        icon = Icons.alternate_email_rounded;
        color = const Color(0xFF1DA1F2);
        break;
      case SocialMediaType.github:
        icon = Icons.code_rounded;
        color = const Color(0xFF333333);
        break;
      case SocialMediaType.dribbble:
        icon = Icons.palette_rounded;
        color = const Color(0xFFEA4C89);
        break;
      case SocialMediaType.behance:
        icon = Icons.brush_rounded;
        color = const Color(0xFF1769FF);
        break;
      default:
        icon = Icons.link_rounded;
        color = SocialTestTheme.primaryBlue;
    }
    
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            // Implementar abertura do link social
          },
          child: Center(
            child: Icon(
              icon,
              color: color,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}