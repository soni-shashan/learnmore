// screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'alphabet_screen.dart';
import 'numbers_screen.dart';
import '../services/tts_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final TTSService _ttsService = TTSService();
  late AnimationController _floatingController;
  late AnimationController _sparkleController;

  @override
  void initState() {
    super.initState();
    _floatingController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
    
    _sparkleController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _floatingController.dispose();
    _sparkleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topLeft,
            radius: 1.5,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
              Color(0xFFf093fb),
              Color(0xFFf5576c),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Floating background elements
            ...List.generate(6, (index) => _buildFloatingElement(index)),
            
            SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  
                  // Enhanced Title with sparkle effect
                  _buildAnimatedTitle(),
                  
                  const SizedBox(height: 60),
                  
                  // Learning Cards
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildEnhancedLearningCard(
                          title: 'Learn ABC',
                          subtitle: 'A to Z with sounds!',
                          icon: '🔤',
                          emoji: '🌈',
                          colors: [
                            const Color(0xFFff9a9e),
                            const Color(0xFFfecfef),
                            const Color(0xFFfecfef),
                          ],
                          onTap: () => _navigateToScreen(const AlphabetScreen()),
                        ).animate().slideX(begin: -1, duration: 1000.ms)
                          .then().shimmer(duration: 1500.ms),
                        
                        const SizedBox(height: 40),
                        
                        _buildEnhancedLearningCard(
                          title: 'Learn 123',
                          subtitle: '1 to 10 with fun!',
                          icon: '🔢',
                          emoji: '⭐',
                          colors: [
                            const Color(0xFFa8edea),
                            const Color(0xFFfed6e3),
                            const Color(0xFFd299c2),
                          ],
                          onTap: () => _navigateToScreen(const NumbersScreen()),
                        ).animate().slideX(begin: 1, duration: 1000.ms)
                          .then().shimmer(duration: 1500.ms),
                      ],
                    ),
                  ),
                  
                  // Welcome message
                  _buildWelcomeMessage(),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedTitle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.2),
            Colors.white.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '✨',
            style: const TextStyle(fontSize: 32),
          ).animate(controller: _sparkleController)
            .scale(begin: Offset(0.8, 0.8), end: Offset(1.2, 1.2))
            .then()
            .scale(begin: Offset(1.2, 1.2), end: Offset(0.8, 0.8)),
          
          const SizedBox(width: 10),
          
          const Text(
            'Kids Learning',
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(
                  blurRadius: 10.0,
                  color: Colors.black26,
                  offset: Offset(2.0, 2.0),
                ),
              ],
            ),
          ),
          
          const SizedBox(width: 10),
          
          Text(
            '✨',
            style: const TextStyle(fontSize: 32),
          ).animate(controller: _sparkleController)
            .scale(begin: Offset(1.2, 1.2), end: Offset(0.8, 0.8))
            .then()
            .scale(begin: Offset(0.8, 0.8), end: Offset(1.2, 1.2)),
        ],
      ),
    ).animate().fadeIn(duration: 800.ms).slideY(begin: -0.3);
  }

  Widget _buildEnhancedLearningCard({
    required String title,
    required String subtitle,
    required String icon,
    required String emoji,
    required List<Color> colors,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: () {
        _ttsService.speakText("Let's learn $title");
        onTap();
      },
      child: Container(
        width: 320,
        height: 140,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colors,
          ),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: colors[0].withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
            BoxShadow(
              color: Colors.white.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(-5, -5),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Background pattern
            Positioned(
              right: -20,
              top: -20,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            
            // Main content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  // Icon section
                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              icon,
                              style: const TextStyle(fontSize: 35),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Text section
                  Expanded(
                    flex: 3,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              emoji,
                              style: const TextStyle(fontSize: 20),
                            ).animate(onPlay: (controller) => controller.repeat())
                              .rotate(begin: 0, end: 0.1, duration: 500.ms)
                              .then()
                              .rotate(begin: 0.1, end: -0.1, duration: 500.ms)
                              .then()
                              .rotate(begin: -0.1, end: 0, duration: 500.ms),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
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

  Widget _buildFloatingElement(int index) {
    final icons = ['🌟', '🎈', '🦋', '🌺', '🎨', '🎪'];
    final double size = 30 + (index * 10);
    final double left = (index * 60.0) % MediaQuery.of(context).size.width;
    final double top = (index * 80.0) % 400;

    return Positioned(
      left: left,
      top: top,
      child: AnimatedBuilder(
        animation: _floatingController,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(
              0,
              20 * _floatingController.value * (index.isEven ? 1 : -1),
            ),
            child: Opacity(
              opacity: 0.3,
              child: Text(
                icons[index % icons.length],
                style: TextStyle(fontSize: size),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWelcomeMessage() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: const Text(
        '🎉 Tap on letters and numbers to hear them! 🎉',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    ).animate().fadeIn(delay: 1500.ms, duration: 800.ms);
  }

  void _navigateToScreen(Widget screen) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => screen,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: animation.drive(
              Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                .chain(CurveTween(curve: Curves.easeInOutCubic)),
            ),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }
}
