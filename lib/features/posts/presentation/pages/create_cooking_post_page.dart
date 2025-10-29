import 'package:flutter/material.dart';
import '../../../../themes/social_test_theme.dart';

/// Página para criar um novo post de culinária
/// Permite adicionar fotos, texto, tags e metadados da receita
class CreateCookingPostPage extends StatefulWidget {
  const CreateCookingPostPage({super.key});

  @override
  State<CreateCookingPostPage> createState() => _CreateCookingPostPageState();
}

class _CreateCookingPostPageState extends State<CreateCookingPostPage> {
  final TextEditingController _contentController = TextEditingController();
  final TextEditingController _tagController = TextEditingController();
  
  String _selectedPostType = 'receita';
  String _selectedDifficulty = 'medium';
  final List<String> _tags = [];
  final List<String> _selectedImages = [];

  final List<Map<String, dynamic>> _postTypes = [
    {'value': 'receita', 'label': 'Receita', 'emoji': '📝'},
    {'value': 'dica', 'label': 'Dica', 'emoji': '💡'},
    {'value': 'review', 'label': 'Review', 'emoji': '⭐'},
    {'value': 'conquista', 'label': 'Conquista', 'emoji': '🏆'},
    {'value': 'pergunta', 'label': 'Pergunta', 'emoji': '❓'},
    {'value': 'inspiração', 'label': 'Inspiração', 'emoji': '✨'},
    {'value': 'técnica', 'label': 'Técnica', 'emoji': '🔪'},
    {'value': 'ingrediente', 'label': 'Ingrediente', 'emoji': '🥕'},
  ];

  @override
  void dispose() {
    _contentController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SocialTestTheme.lightGray,
      appBar: AppBar(
        title: const Text('Novo Post'),
        elevation: 0,
        backgroundColor: SocialTestTheme.pureWhite,
        actions: [
          TextButton(
            onPressed: _canPublish() ? _publishPost : null,
            child: Text(
              'Publicar',
              style: TextStyle(
                color: _canPublish() 
                    ? SocialTestTheme.primaryBlue 
                    : SocialTestTheme.mediumGray,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tipo de post
            _buildPostTypeSelector(),
            
            const SizedBox(height: 20),
            
            // Campo de texto principal
            _buildContentField(),
            
            const SizedBox(height: 20),
            
            // Adicionar fotos
            _buildImageSection(),
            
            const SizedBox(height: 20),
            
            // Metadados da receita (apenas para tipo receita)
            if (_selectedPostType == 'receita') ...[
              _buildRecipeMetadata(),
              const SizedBox(height: 20),
            ],
            
            // Tags
            _buildTagsSection(),
            
            const SizedBox(height: 100), // Espaço para o botão flutuante
          ],
        ),
      ),
    );
  }

  Widget _buildPostTypeSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SocialTestTheme.pureWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: SocialTestTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tipo de Post',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: SocialTestTheme.darkGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: 12),
          
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _postTypes.map((type) {
              final isSelected = _selectedPostType == type['value'];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedPostType = type['value'];
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected 
                        ? SocialTestTheme.primaryBlue
                        : SocialTestTheme.lightGray,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        type['emoji'],
                        style: const TextStyle(fontSize: 12),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        type['label'],
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isSelected 
                              ? SocialTestTheme.pureWhite
                              : SocialTestTheme.darkGray,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildContentField() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SocialTestTheme.pureWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: SocialTestTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Compartilhe sua receita, dica ou experiência',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: SocialTestTheme.darkGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: 12),
          
          TextField(
            controller: _contentController,
            maxLines: 8,
            decoration: InputDecoration(
              hintText: _getContentHint(),
              hintStyle: TextStyle(
                color: SocialTestTheme.mediumGray,
                fontSize: 14,
              ),
              border: InputBorder.none,
              filled: false,
            ),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SocialTestTheme.pureWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: SocialTestTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Fotos',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: SocialTestTheme.darkGray,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton.icon(
                onPressed: _addImage,
                icon: const Icon(
                  Icons.add_photo_alternate_outlined,
                  size: 18,
                ),
                label: const Text('Adicionar'),
                style: TextButton.styleFrom(
                  foregroundColor: SocialTestTheme.primaryBlue,
                ),
              ),
            ],
          ),
          
          if (_selectedImages.isEmpty) ...[
            const SizedBox(height: 12),
            Container(
              height: 100,
              decoration: BoxDecoration(
                border: Border.all(
                  color: SocialTestTheme.lightGray,
                  style: BorderStyle.solid,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.image_outlined,
                      color: SocialTestTheme.mediumGray,
                      size: 32,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Nenhuma foto adicionada',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: SocialTestTheme.mediumGray,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ] else ...[
            const SizedBox(height: 12),
            // Lista de imagens (mock)
            Text(
              '${_selectedImages.length} foto(s) selecionada(s)',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: SocialTestTheme.mediumGray,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRecipeMetadata() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SocialTestTheme.pureWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: SocialTestTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Detalhes da Receita',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: SocialTestTheme.darkGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Dificuldade
          _buildMetadataField(
            label: 'Dificuldade',
            child: DropdownButton<String>(
              value: _selectedDifficulty,
              isExpanded: true,
              underline: const SizedBox(),
              items: [
                DropdownMenuItem(value: 'easy', child: Text('🟢 Fácil')),
                DropdownMenuItem(value: 'medium', child: Text('🟡 Médio')),
                DropdownMenuItem(value: 'hard', child: Text('🔴 Difícil')),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedDifficulty = value!;
                });
              },
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Tempo de preparo
          _buildMetadataField(
            label: 'Tempo de Preparo (minutos)',
            child: TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Ex: 30',
                border: InputBorder.none,
                filled: false,
              ),
              onChanged: (value) {
                // Tempo de preparo - implementar se necessário
              },
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Porções
          _buildMetadataField(
            label: 'Número de Porções',
            child: TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Ex: 4',
                border: InputBorder.none,
                filled: false,
              ),
              onChanged: (value) {
                // Número de porções - implementar se necessário
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetadataField({
    required String label,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: SocialTestTheme.darkGray,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: SocialTestTheme.lightGray,
            borderRadius: BorderRadius.circular(8),
          ),
          child: child,
        ),
      ],
    );
  }

  Widget _buildTagsSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SocialTestTheme.pureWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: SocialTestTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tags',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: SocialTestTheme.darkGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: 12),
          
          TextField(
            controller: _tagController,
            decoration: InputDecoration(
              hintText: 'Digite uma tag e pressione Enter',
              suffixIcon: IconButton(
                icon: const Icon(Icons.add),
                onPressed: _addTag,
              ),
            ),
            onSubmitted: (_) => _addTag(),
          ),
          
          if (_tags.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _tags.map((tag) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: SocialTestTheme.lightBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '#$tag',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: SocialTestTheme.primaryBlue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () => _removeTag(tag),
                        child: Icon(
                          Icons.close,
                          size: 14,
                          color: SocialTestTheme.primaryBlue,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  String _getContentHint() {
    switch (_selectedPostType) {
      case 'receita':
        return 'Compartilhe os ingredientes, modo de preparo e suas dicas especiais...';
      case 'dica':
        return 'Qual dica você gostaria de compartilhar com a comunidade?';
      case 'review':
        return 'Conte sobre sua experiência no restaurante ou com o produto...';
      case 'conquista':
        return 'Compartilhe sua conquista culinária e inspire outros!';
      case 'pergunta':
        return 'Faça sua pergunta para a comunidade de chefs...';
      case 'inspiração':
        return 'O que te inspirou na cozinha hoje?';
      case 'técnica':
        return 'Explique a técnica culinária que você domina...';
      case 'ingrediente':
        return 'Fale sobre este ingrediente especial...';
      default:
        return 'O que você gostaria de compartilhar?';
    }
  }

  void _addImage() {
    // Simulação de adição de imagem
    setState(() {
      _selectedImages.add('image_${_selectedImages.length + 1}');
    });
  }

  void _addTag() {
    final tag = _tagController.text.trim();
    if (tag.isNotEmpty && !_tags.contains(tag)) {
      setState(() {
        _tags.add(tag);
        _tagController.clear();
      });
    }
  }

  void _removeTag(String tag) {
    setState(() {
      _tags.remove(tag);
    });
  }

  bool _canPublish() {
    return _contentController.text.trim().isNotEmpty;
  }

  void _publishPost() {
    // Implementar lógica de publicação
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Post publicado com sucesso! 🎉'),
        backgroundColor: SocialTestTheme.successGreen,
      ),
    );
    Navigator.of(context).pop();
  }
}