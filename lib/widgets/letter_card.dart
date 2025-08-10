// widgets/enhanced_letter_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class EnhancedLetterCard extends StatefulWidget {
  final String letter;
  final VoidCallback onTap;

  const EnhancedLetterCard({
    super.key,
    required this.letter,
    required this.onTap,
  });

  @override
  State<EnhancedLetterCard> createState() => _EnhancedLetterCardState();
}

class _EnhancedLetterCardState extends State<EnhancedLetterCard> 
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
                  colors: _getLetterColors(widget.letter),
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: _getLetterColors(widget.letter)[0].withOpacity(0.4),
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
                        // Large letter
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
                              widget.letter,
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
                        
                        // Small letter and emoji
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              widget.letter.toLowerCase(),
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _getEmojiForLetter(widget.letter),
                              style: const TextStyle(fontSize: 24),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 4),
                        
                        // Word hint
                        Text(
                          _getWordForLetter(widget.letter),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                            fontWeight: FontWeight.w500,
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

  List<Color> _getLetterColors(String letter) {
    final int index = letter.codeUnitAt(0) - 65;
    final List<List<Color>> colorPairs = [
      [const Color(0xFFff6b6b), const Color(0xFFee5a24)], // A - Red
      [const Color(0xFF4ecdc4), const Color(0xFF44a08d)], // B - Teal
      [const Color(0xFF45b7d1), const Color(0xFF2980b9)], // C - Blue
      [const Color(0xFF96ceb4), const Color(0xFF6ab04c)], // D - Green
      [const Color(0xFFfeca57), const Color(0xFFff9ff3)], // E - Yellow
      [const Color(0xFFff9ff3), const Color(0xFFf368e0)], // F - Pink
      [const Color(0xFF54a0ff), const Color(0xFF2e86de)], // G - Light Blue
      [const Color(0xFF5f27cd), const Color(0xFF341f97)], // H - Purple
      [const Color(0xFFff6348), const Color(0xFFe17055)], // I - Orange
      [const Color(0xFF1dd1a1), const Color(0xFF10ac84)], // J - Mint
      [const Color(0xFFfeca57), const Color(0xFFff9f43)], // K - Amber
      [const Color(0xFF48dbfb), const Color(0xFF0abde3)], // L - Cyan
      [const Color(0xFFff9ff3), const Color(0xFFf368e0)], // M - Magenta
      [const Color(0xFF7bed9f), const Color(0xFF70a1ff)], // N - Light Green
      [const Color(0xFFff7675), const Color(0xFFd63031)], // O - Coral
      [const Color(0xFF6c5ce7), const Color(0xFFa29bfe)], // P - Lavender
      [const Color(0xFFfd79a8), const Color(0xFFe84393)], // Q - Rose
      [const Color(0xFF00b894), const Color(0xFF00cec9)], // R - Turquoise
      [const Color(0xFFfdcb6e), const Color(0xFFf39c12)], // S - Gold
      [const Color(0xFF6c5ce7), const Color(0xFF74b9ff)], // T - Periwinkle
      [const Color(0xFFe17055), const Color(0xFFd63031)], // U - Salmon
      [const Color(0xFF00b894), const Color(0xFF55a3ff)], // V - Seafoam
      [const Color(0xFFa29bfe), const Color(0xFF6c5ce7)], // W - Violet
      [const Color(0xFFff7675), const Color(0xFFe84393)], // X - Cherry
      [const Color(0xFFfdcb6e), const Color(0xFFf39c12)], // Y - Sunshine
      [const Color(0xFF74b9ff), const Color(0xFF0984e3)], // Z - Sky Blue
    ];
    return colorPairs[index % colorPairs.length];
  }

  String _getEmojiForLetter(String letter) {
    const Map<String, String> letterEmojis = {
      'A': '🍎', 'B': '⚽', 'C': '🐱', 'D': '🐶', 'E': '🐘',
      'F': '🐠', 'G': '🐐', 'H': '🏠', 'I': '🍦', 'J': '🧃',
      'K': '🪁', 'L': '🦁', 'M': '🐵', 'N': '👃', 'O': '🍊',
      'P': '🦜', 'Q': '👸', 'R': '🐰', 'S': '☀️', 'T': '🐅',
      'U': '☂️', 'V': '🚐', 'W': '💧', 'X': '🎵', 'Y': '💛', 'Z': '🦓'
    };
    return letterEmojis[letter] ?? '⭐';
  }

  String _getWordForLetter(String letter) {
    const Map<String, String> letterWords = {
      'A': 'Apple', 'B': 'Ball', 'C': 'Cat', 'D': 'Dog', 'E': 'Elephant',
      'F': 'Fish', 'G': 'Goat', 'H': 'House', 'I': 'Ice cream', 'J': 'Juice',
      'K': 'Kite', 'L': 'Lion', 'M': 'Monkey', 'N': 'Nose', 'O': 'Orange',
      'P': 'Parrot', 'Q': 'Queen', 'R': 'Rabbit', 'S': 'Sun', 'T': 'Tiger',
      'U': 'Umbrella', 'V': 'Van', 'W': 'Water', 'X': 'Xylophone', 'Y': 'Yellow', 'Z': 'Zebra'
    };
    return letterWords[letter] ?? '';
  }
}
