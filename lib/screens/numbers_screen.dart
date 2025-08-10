// screens/numbers_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../services/tts_service.dart';
import '../widgets/enhanced_number_card.dart';

class NumbersScreen extends StatefulWidget {
  const NumbersScreen({super.key});

  @override
  State<NumbersScreen> createState() => _NumbersScreenState();
}

class _NumbersScreenState extends State<NumbersScreen> with TickerProviderStateMixin {
  final TTSService _ttsService = TTSService();
  final List<int> _numbers = List.generate(10, (index) => index + 1);
  late AnimationController _headerController;

  @override
  void initState() {
    super.initState();
    _headerController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    
    _ttsService.speakText("Welcome to number learning! Tap any number to hear it.");
  }

  @override
  void dispose() {
    _headerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Color(0xFFa8edea),
              Color(0xFFfed6e3),
              Color(0xFFd299c2),
              Color(0xFFfef9d7),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildEnhancedHeader(),
              
              // Instruction text
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  '👆 Tap any number to hear it and count together!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ).animate().fadeIn(delay: 500.ms),
              
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.1,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: _numbers.length,
                  itemBuilder: (context, index) {
                    return EnhancedNumberCard(
                      number: _numbers[index],
                      onTap: () => _ttsService.speakNumber(_numbers[index]),
                    ).animate().scale(
                      delay: Duration(milliseconds: index * 80),
                      duration: 600.ms,
                      curve: Curves.elasticOut,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEnhancedHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: IconButton(
              onPressed: () {
                _ttsService.speakText("Going back to main menu");
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 24),
            ),
          ),
          
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.symmetric(vertical: 15),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.3),
                    Colors.white.withOpacity(0.1),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedBuilder(
                    animation: _headerController,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: 1.0 + (_headerController.value * 0.1),
                        child: const Text('🔢', style: TextStyle(fontSize: 28)),
                      );
                    },
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Learn Numbers',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 10),
                  AnimatedBuilder(
                    animation: _headerController,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: 1.0 + ((1 - _headerController.value) * 0.1),
                        child: const Text('🎵', style: TextStyle(fontSize: 28)),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: IconButton(
              onPressed: () {
                _ttsService.speakText("Let me count from 1 to 10 for you!");
                _countAllNumbers();
              },
              icon: const Icon(Icons.volume_up, color: Colors.white, size: 24),
            ),
          ),
        ],
      ),
    ).animate().slideY(begin: -0.5, duration: 800.ms);
  }

  void _countAllNumbers() async {
    for (int number in _numbers) {
      await Future.delayed(const Duration(milliseconds: 1500));
      _ttsService.speakNumber(number);
    }
  }
}
