import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../themes/social_test_theme.dart';
import '../../data/models/cooking_post.dart';

/// Widget que renderiza um post de culinária no feed
/// Inclui autor, conteúdo, imagens, tags e ações (like, comentário, compartilhar)
class CookingPostCard extends StatefulWidget {
  final CookingPost post;
  final VoidCallback? onLike;
  final VoidCallback? onComment;
  final VoidCallback? onShare;
  final VoidCallback? onBookmark;
  final VoidCallback? onAuthorTap;

  const CookingPostCard({
    super.key,
    required this.post,
    this.onLike,
    this.onComment,
    this.onShare,
    this.onBookmark,
    this.onAuthorTap,
  });

  @override
  State<CookingPostCard> createState() => _CookingPostCardState();
}

class _CookingPostCardState extends State<CookingPostCard> {
  late PageController _imageController;
  int _currentImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _imageController = PageController();
  }

  @override
  void dispose() {
    _imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: SocialTestTheme.pureWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: SocialTestTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header do post
          _buildPostHeader(),
          
          // Conteúdo do post
          if (widget.post.content.isNotEmpty) _buildPostContent(),
          
          // Tags e metadata
          _buildPostMetadata(),
          
          // Imagens do post
          if (widget.post.imageUrls.isNotEmpty) _buildPostImages(),
          
          // Ações do post (like, comentário, compartilhar)
          _buildPostActions(),
        ],
      ),
    );
  }

  Widget _buildPostHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Avatar do autor
          GestureDetector(
            onTap: widget.onAuthorTap,
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: widget.post.isVerified 
                      ? SocialTestTheme.accentYellow 
                      : SocialTestTheme.lightBlue,
                  width: 2,
                ),
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: widget.post.authorAvatarUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: SocialTestTheme.lightGray,
                    child: const Icon(
                      Icons.person,
                      color: SocialTestTheme.mediumGray,
                      size: 20,
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: SocialTestTheme.lightGray,
                    child: const Icon(
                      Icons.person,
                      color: SocialTestTheme.mediumGray,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          const SizedBox(width: 12),
          
          // Informações do autor
          Expanded(
            child: GestureDetector(
              onTap: widget.onAuthorTap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        widget.post.authorName,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: SocialTestTheme.darkGray,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (widget.post.isVerified) ...[
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.verified,
                          color: SocialTestTheme.accentYellow,
                          size: 16,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text(
                        widget.post.authorTitle,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: SocialTestTheme.mediumGray,
                        ),
                      ),
                      Text(
                        ' • ${widget.post.timeAgo}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: SocialTestTheme.mediumGray,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          // Tipo do post
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _getTypeColor().withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.post.type.emoji,
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(width: 4),
                Text(
                  widget.post.type.displayName,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: _getTypeColor(),
                    fontWeight: FontWeight.w500,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          
          // Menu de opções
          IconButton(
            onPressed: () {
              // Implementar menu de opções
            },
            icon: const Icon(
              Icons.more_horiz_rounded,
              color: SocialTestTheme.mediumGray,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostContent() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Text(
        widget.post.content,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: SocialTestTheme.darkGray,
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildPostMetadata() {
    final metadata = <Widget>[];
    
    // Dificuldade
    if (widget.post.difficulty != null) {
      metadata.add(
        _buildMetadataChip(
          icon: widget.post.difficulty!.emoji,
          label: widget.post.difficulty!.displayName,
          color: _getDifficultyColor(),
        ),
      );
    }
    
    // Tempo de preparo
    if (widget.post.prepTimeMinutes != null) {
      metadata.add(
        _buildMetadataChip(
          icon: '⏱️',
          label: widget.post.formattedPrepTime,
          color: SocialTestTheme.primaryBlue,
        ),
      );
    }
    
    // Porções
    if (widget.post.servings != null) {
      metadata.add(
        _buildMetadataChip(
          icon: '🍽️',
          label: '${widget.post.servings} porções',
          color: SocialTestTheme.mediumGray,
        ),
      );
    }

    if (metadata.isEmpty && widget.post.tags.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Metadata chips
          if (metadata.isNotEmpty) ...[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: metadata,
            ),
            const SizedBox(height: 12),
          ],
          
          // Tags
          if (widget.post.tags.isNotEmpty)
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: widget.post.tags.take(5).map((tag) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: SocialTestTheme.lightBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '#$tag',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: SocialTestTheme.primaryBlue,
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                    ),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }

  Widget _buildMetadataChip({
    required String icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            icon,
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w500,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostImages() {
    return Column(
      children: [
        // Carrossel de imagens
        SizedBox(
          height: 250,
          child: PageView.builder(
            controller: _imageController,
            onPageChanged: (index) {
              setState(() {
                _currentImageIndex = index;
              });
            },
            itemCount: widget.post.imageUrls.length,
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: widget.post.imageUrls[index],
                    fit: BoxFit.cover,
                    width: double.infinity,
                    placeholder: (context, url) => Container(
                      color: SocialTestTheme.lightGray,
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: SocialTestTheme.primaryBlue,
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: SocialTestTheme.lightGray,
                      child: const Icon(
                        Icons.image_not_supported,
                        color: SocialTestTheme.mediumGray,
                        size: 48,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        
        // Indicadores de página (se mais de uma imagem)
        if (widget.post.imageUrls.length > 1) ...[
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.post.imageUrls.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index == _currentImageIndex
                      ? SocialTestTheme.primaryBlue
                      : SocialTestTheme.lightGray,
                ),
              ),
            ),
          ),
        ],
        
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildPostActions() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Like
          _buildActionButton(
            icon: widget.post.isLiked 
                ? Icons.favorite 
                : Icons.favorite_border,
            label: _formatCount(widget.post.likesCount),
            isActive: widget.post.isLiked,
            activeColor: Colors.red,
            onTap: widget.onLike,
          ),
          
          const SizedBox(width: 24),
          
          // Comentários
          _buildActionButton(
            icon: Icons.chat_bubble_outline,
            label: _formatCount(widget.post.commentsCount),
            isActive: false,
            onTap: widget.onComment,
          ),
          
          const SizedBox(width: 24),
          
          // Compartilhar
          _buildActionButton(
            icon: Icons.share_outlined,
            label: _formatCount(widget.post.sharesCount),
            isActive: false,
            onTap: widget.onShare,
          ),
          
          const Spacer(),
          
          // Bookmark
          _buildActionButton(
            icon: widget.post.isBookmarked 
                ? Icons.bookmark 
                : Icons.bookmark_border,
            label: null,
            isActive: widget.post.isBookmarked,
            activeColor: SocialTestTheme.accentYellow,
            onTap: widget.onBookmark,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String? label,
    required bool isActive,
    Color? activeColor,
    VoidCallback? onTap,
  }) {
    final color = isActive 
        ? (activeColor ?? SocialTestTheme.primaryBlue)
        : SocialTestTheme.mediumGray;

    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 20,
            color: color,
          ),
          if (label != null) ...[
            const SizedBox(width: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Color _getTypeColor() {
    switch (widget.post.type) {
      case CookingPostType.recipe:
        return SocialTestTheme.successGreen;
      case CookingPostType.tip:
        return SocialTestTheme.accentYellow;
      case CookingPostType.review:
        return Colors.orange;
      case CookingPostType.achievement:
        return Colors.purple;
      case CookingPostType.question:
        return SocialTestTheme.primaryBlue;
      case CookingPostType.inspiration:
        return Colors.pink;
      case CookingPostType.technique:
        return Colors.teal;
      case CookingPostType.ingredient:
        return Colors.green;
    }
  }

  Color _getDifficultyColor() {
    switch (widget.post.difficulty!) {
      case CookingDifficulty.easy:
        return SocialTestTheme.successGreen;
      case CookingDifficulty.medium:
        return Colors.orange;
      case CookingDifficulty.hard:
        return SocialTestTheme.alertRed;
    }
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k';
    } else {
      return count.toString();
    }
  }
}