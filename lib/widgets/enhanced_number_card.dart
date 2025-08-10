// widgets/enhanced_number_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class EnhancedNumberCard extends StatefulWidget {
  final int number;
  final VoidCallback onTap;

  const EnhancedNumberCard({
    super.key,
    required this.number,
    required this.onTap,
  });

  @override
  State<EnhancedNumberCard> createState() => _EnhancedNumberCardState();
}

class _EnhancedNumberCardState extends State<EnhancedNumberCard> 
    with TickerProviderStateMixin {
  bool _isPressed = false;
  late AnimationController _pulseController;
  late AnimationController _bounceController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
    
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _bounceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => _isPressed = true);
        _bounceController.forward();
      },
      onTapUp: (_) {
        setState(() => _isPressed = false);
        _bounceController.reverse();
      },
      onTapCancel: () {
        setState(() => _isPressed = false);
        _bounceController.reverse();
      },
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _bounceController,
        builder: (context, child) {
          return Transform.scale(
            scale: _isPressed ? 0.9 : 1.0,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: _getNumberColors(widget.number),
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: _getNumberColors(widget.number)[0].withOpacity(0.4),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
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
                  // Animated background circle
                  Positioned(
                    right: -30,
                    top: -30,
                    child: AnimatedBuilder(
                      animation: _pulseController,
                      builder: (context, child) {
                        return Container(
                          width: 80 + (20 * _pulseController.value),
                          height: 80 + (20 * _pulseController.value),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                        );
                      },
                    ),
                  ),
                  
                  // Main content
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Large number
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              '${widget.number}',
                              style: const TextStyle(
                                fontSize: 42,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    blurRadius: 5.0,
                                    color: Colors.black26,
                                    offset: Offset(2.0, 2.0),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 12),
                        
                        // Emoji representation
                        Text(
                          _getEmojiForNumber(widget.number),
                          style: const TextStyle(fontSize: 32),
                        ),
                        
                        const SizedBox(height: 4),
                        
                        // Number word
                        Text(
                          _getWordForNumber(widget.number),
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Sound indicator
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.volume_up,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ).animate().shimmer(duration: 3000.ms, delay: 2000.ms);
  }

  List<Color> _getNumberColors(int number) {
    final List<List<Color>> colorPairs = [
      [const Color(0xFF667eea), const Color(0xFF764ba2)], // 1 - Purple Blue
      [const Color(0xFFf093fb), const Color(0xFFf5576c)], // 2 - Pink Red
      [const Color(0xFF4facfe), const Color(0xFF00f2fe)], // 3 - Blue Cyan
      [const Color(0xFF43e97b), const Color(0xFF38f9d7)], // 4 - Green Mint
      [const Color(0xFFfa709a), const Color(0xFFfee140)], // 5 - Pink Yellow
      [const Color(0xFFa8edea), const Color(0xFFfed6e3)], // 6 - Mint Pink
      [const Color(0xFFffecd2), const Color(0xFFfcb69f)], // 7 - Peach Orange
      [const Color(0xFFff8a80), const Color(0xFFea4c89)], // 8 - Coral Pink
      [const Color(0xFF8fd3f4), const Color(0xFF84fab0)], // 9 - Sky Green
      [const Color(0xFFd299c2), const Color(0xFFfef9d7)], // 10 - Lavender Cream
    ];
    return colorPairs[(widget.number - 1) % colorPairs.length];
  }

  String _getEmojiForNumber(int number) {
    const List<String> emojis = [
      '⭐', '🎈🎈', '🌟🌟🌟', '🍀🍀🍀🍀', '✋',
      '🌸🌸🌸🌸🌸🌸', '🌈', '🎪🎪🎪🎪🎪🎪🎪🎪', '🎯🎯🎯🎯🎯🎯🎯🎯🎯', '🎉🎊'
    ];
    return emojis[widget.number - 1];
  }

  String _getWordForNumber(int number) {
    const List<String> words = [
      'One', 'Two', 'Three', 'Four', 'Five',
      'Six', 'Seven', 'Eight', 'Nine', 'Ten'
    ];
    return words[widget.number - 1];
  }
}
