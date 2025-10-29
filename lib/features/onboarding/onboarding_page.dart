import 'package:flutter/material.dart';
import '../../themes/social_test_theme.dart';
import '../specialists/presentation/specialists_main_page.dart';

/// Tela de onboarding do SOCIAL TEST
/// Interface moderna com gradientes, shapes e design atrativo
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;

  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    
    // Configurar animações
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeOutBack,
    ));

    // Iniciar animações sequencialmente
    _startAnimations();
  }

  void _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _fadeController.forward();
    
    await Future.delayed(const Duration(milliseconds: 200));
    _slideController.forward();
    
    await Future.delayed(const Duration(milliseconds: 200));
    _scaleController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    return Scaffold(
      body: Stack(
        children: [
          // Background com gradiente e shapes
          _buildAnimatedBackground(size),
          
          // Conteúdo principal
          SafeArea(
            child: Padding(
              padding: SocialTestTheme.largePadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(flex: 2),
                  
                  // Título principal animado
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Find the Perfect',
                            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              color: SocialTestTheme.darkGray,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          
                          // Palavra destacada com gradiente
                          ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [
                                SocialTestTheme.primaryBlue,
                                SocialTestTheme.accentBlue,
                              ],
                            ).createShader(bounds),
                            child: Text(
                              'Specialist',
                              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          
                          const SizedBox(height: 8),
                          Text(
                            'for Your Project',
                            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              color: SocialTestTheme.darkGray,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: SocialTestTheme.largeSpacing),
                  
                  // Subtítulo
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Text(
                        'Connect with top-rated professionals, discover their latest work, and find the perfect match for your next project.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: SocialTestTheme.mediumGray,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ),
                  
                  const Spacer(flex: 3),
                  
                  // Botão principal animado
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: _buildActionButton(context),
                  ),
                  
                  const SizedBox(height: SocialTestTheme.defaultSpacing),
                  
                  // Indicadores de features
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildFeatureIndicators(),
                  ),
                  
                  const Spacer(flex: 1),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedBackground(Size size) {
    return Stack(
      children: [
        // Gradiente de fundo
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFAFBFC),
                Color(0xFFF0F4F8),
                Color(0xFFE6F0FF),
              ],
            ),
          ),
        ),
        
        // Shapes decorativos animados
        Positioned(
          top: size.height * 0.1,
          right: -size.width * 0.2,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Container(
              width: size.width * 0.6,
              height: size.width * 0.6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    SocialTestTheme.primaryBlue.withOpacity(0.1),
                    SocialTestTheme.lightBlue.withOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        
        Positioned(
          bottom: size.height * 0.2,
          left: -size.width * 0.1,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Container(
              width: size.width * 0.4,
              height: size.width * 0.4,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    SocialTestTheme.accentBlue.withOpacity(0.08),
                    SocialTestTheme.lightBlue.withOpacity(0.03),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        
        // Elementos geométricos flutuantes
        Positioned(
          top: size.height * 0.3,
          left: size.width * 0.1,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [
                    SocialTestTheme.primaryBlue.withOpacity(0.15),
                    SocialTestTheme.accentBlue.withOpacity(0.1),
                  ],
                ),
              ),
            ),
          ),
        ),
        
        Positioned(
          bottom: size.height * 0.4,
          right: size.width * 0.15,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    SocialTestTheme.accentYellow.withOpacity(0.2),
                    SocialTestTheme.accentYellow.withOpacity(0.1),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [
            SocialTestTheme.primaryBlue,
            SocialTestTheme.accentBlue,
          ],
        ),
        boxShadow: SocialTestTheme.interactiveShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.of(context).pushReplacement(
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    const SpecialistsMainPage(),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  return SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(1.0, 0.0),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    )),
                    child: child,
                  );
                },
                transitionDuration: const Duration(milliseconds: 600),
              ),
            );
          },
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Go ahead',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: SocialTestTheme.pureWhite,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: SocialTestTheme.pureWhite,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureIndicators() {
    final features = [
      {'icon': Icons.search_rounded, 'text': 'Discover top talent'},
      {'icon': Icons.star_rounded, 'text': 'Verified ratings'},
      {'icon': Icons.message_rounded, 'text': 'Direct messaging'},
    ];

    return Column(
      children: features.asMap().entries.map((entry) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: entry.key < features.length - 1 ? 16 : 0,
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: SocialTestTheme.lightBlue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  entry.value['icon'] as IconData,
                  color: SocialTestTheme.primaryBlue,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  entry.value['text'] as String,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: SocialTestTheme.mediumGray,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}