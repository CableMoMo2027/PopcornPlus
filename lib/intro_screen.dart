import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:ggez2/Screen/login2_screen.dart';
import 'package:ggez2/Screen/login_screen.dart';
import 'package:ggez2/services/tmdb_service.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ggez2/Screen/Profile_screen/galleria_app_fixed.dart';
import 'package:ggez2/Screen/login2_screen.fixed.dart';
  
// Constants for better maintainability
class AppConstants {
  static const double defaultImageSize = 220.0;
  static const double defaultRingWidth = 6.0;
  static const double defaultPadding = 20.0;
  static const double defaultBorderRadius = 20.0;
  static const int pulseAnimationDuration = 2000;
  static const int rotateAnimationDuration = 8000;
}

// Enhanced Floating Card
class FloatingCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final double borderRadius;

  const FloatingCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppConstants.defaultPadding),
    this.borderRadius = AppConstants.defaultBorderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.1),
            Colors.white.withOpacity(0.05),
          ],
        ),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            spreadRadius: 0,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: padding,
        child: child,
      ),
    );
  }
}

// Circular Image Frame with animations
class CircularImageFrame extends StatefulWidget {
  final String url;
  final double size;
  final double ringWidth;
  final List<Color> ringColors;
  final bool isAsset;
  final bool enablePulse;

  const CircularImageFrame.network({
    super.key,
    required this.url,
    required this.size,
    required this.ringWidth,
    required this.ringColors,
    this.enablePulse = true,
  }) : isAsset = false;

  const CircularImageFrame.assets({
    super.key,
    required this.url,
    required this.size,
    required this.ringWidth,
    required this.ringColors,
    this.enablePulse = true,
  }) : isAsset = true;

  @override
  State<CircularImageFrame> createState() => _CircularImageFrameState();
}

class _CircularImageFrameState extends State<CircularImageFrame>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _rotateController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();
    
    _pulseController = AnimationController(
      duration: Duration(milliseconds: AppConstants.pulseAnimationDuration),
      vsync: this,
    );
    
    _rotateController = AnimationController(
      duration: Duration(milliseconds: AppConstants.rotateAnimationDuration),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _rotateAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _rotateController,
      curve: Curves.linear,
    ));

    if (widget.enablePulse) {
      _pulseController.repeat(reverse: true);
    }
    _rotateController.repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_pulseAnimation, _rotateAnimation]),
      builder: (context, child) {
        return Transform.scale(
          scale: _pulseAnimation.value,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer rotating ring
              Transform.rotate(
                angle: _rotateAnimation.value * 2 * math.pi,
                child: Container(
                  width: widget.size + 30,
                  height: widget.size + 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: SweepGradient(
                      colors: [
                        ...widget.ringColors,
                        widget.ringColors.first,
                      ],
                      stops: const [0.0, 0.33, 0.66, 1.0],
                    ),
                  ),
                ),
              ),
              // Main image container
              Container(
                width: widget.size,
                height: widget.size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: widget.ringColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: widget.ringColors.first.withOpacity(0.4),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.all(widget.ringWidth),
                  child: ClipOval(
                    child: widget.isAsset
                        ? Image.asset(
                            widget.url,
                            width: widget.size - widget.ringWidth * 2,
                            height: widget.size - widget.ringWidth * 2,
                            fit: BoxFit.cover,
                          )
                        : Image.network(
                            widget.url,
                            width: widget.size - widget.ringWidth * 2,
                            height: widget.size - widget.ringWidth * 2,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, progress) {
                              if (progress == null) return child;
                              return Center(
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    widget.ringColors.first,
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Animated Background Widget
class AnimatedBackground extends StatefulWidget {
  final Widget child;

  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late AnimationController _controller1;
  late AnimationController _controller2;
  late Animation<double> _animation1;
  late Animation<double> _animation2;

  @override
  void initState() {
    super.initState();
    
    _controller1 = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    );
    
    _controller2 = AnimationController(
      duration: const Duration(seconds: 12),
      vsync: this,
    );

    _animation1 = Tween<double>(begin: 0, end: 1).animate(_controller1);
    _animation2 = Tween<double>(begin: 0, end: 1).animate(_controller2);

    _controller1.repeat();
    _controller2.repeat();
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_animation1, _animation2]),
      builder: (context, child) {
        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF0A0A23),
                Color(0xFF1A0B42),
                Color(0xFF2D1B54),
                Color(0xFF0F172A),
              ],
              stops: [0.0, 0.3, 0.7, 1.0],
            ),
          ),
          child: Stack(
            children: [
              // Animated gradient orbs
              Positioned(
                top: 100 + (50 * _animation1.value),
                right: 50 + (30 * _animation2.value),
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFF6366F1).withOpacity(0.3),
                        const Color(0xFF6366F1).withOpacity(0.0),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 150 + (40 * _animation2.value),
                left: 30 + (50 * _animation1.value),
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFFEC4899).withOpacity(0.2),
                        const Color(0xFFEC4899).withOpacity(0.0),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 300 + (60 * _animation1.value),
                left: 200 + (40 * _animation2.value),
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFF8B5CF6).withOpacity(0.25),
                        const Color(0xFF8B5CF6).withOpacity(0.0),
                      ],
                    ),
                  ),
                ),
              ),
              // Grid pattern overlay
              CustomPaint(
                size: Size.infinite,
                painter: GridPainter(
                  animation: _animation1.value,
                ),
              ),
              widget.child,
            ],
          ),
        );
      },
    );
  }
}

// Custom Grid Pattern Painter
class GridPainter extends CustomPainter {
  final double animation;

  GridPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.03 + (0.02 * animation))
      ..strokeWidth = 1;

    const spacing = 50.0;
    
    // Draw vertical lines
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }
    
    // Draw horizontal lines
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Enhanced IntroScreen
class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with TickerProviderStateMixin {
  final GlobalKey<IntroductionScreenState> _introKey = GlobalKey<IntroductionScreenState>();
  
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _onDone(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('ON_BOARDING', false);

    if (mounted) {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => const LoginScreennn(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );
    }
  }

  // Modified method to handle skip button - go to last page instead of finishing
  void _onSkip() {
    _introKey.currentState?.animateScroll(2); // Go to page 3 (index 2)
  }

  Widget _buildFeatureItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String number, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.1),
            Colors.white.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureList() {
    return Column(
      children: [
        _buildFeatureRow(Icons.hd, 'HD/4K Streaming'),
        const SizedBox(height: 8),
        _buildFeatureRow(Icons.download, 'Offline Downloads'),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildFeatureRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFFEF4444),
          size: 16,
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      PageViewModel(
        title: '',
        bodyWidget: Container(),
        image: Column(
          children: [
            const SizedBox(height: 20),
            CircularImageFrame.assets(
              url: 'assets/images/0.gif',
              size: AppConstants.defaultImageSize,
              ringWidth: AppConstants.defaultRingWidth,
              ringColors: const [
                Color(0xFF6366F1),
                Color(0xFF8B5CF6),
                Color(0xFFEC4899),
              ],
            ),
            const SizedBox(height: 30),
            FloatingCard(
              child: Column(
                children: [
                  const Text(
                    '🎬',
                    style: TextStyle(fontSize: 40),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Watch Anytime, Anywhere',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -0.5,
                      height: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 3,
                    width: 60,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6366F1), Color(0xFFEC4899)],
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Discover thousands of movies and series at your fingertips.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildFeatureItem('4K', 'Quality'),
                      _buildFeatureItem('∞', 'Content'),
                      _buildFeatureItem('📱', 'Devices'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        decoration: const PageDecoration(
          contentMargin: EdgeInsets.zero,
          imagePadding: EdgeInsets.zero,
          fullScreen: true,
        ),
      ),
      PageViewModel(
        title: '',
        bodyWidget: Container(),
        image: Column(
          children: [
            const SizedBox(height: 20),
            CircularImageFrame.assets(
              url: 'assets/images/1(1).gif',
              size: AppConstants.defaultImageSize,
              ringWidth: AppConstants.defaultRingWidth,
              ringColors: const [
                Color(0xFF059669), // Emerald
                Color(0xFF0891B2), // Sky
                Color(0xFF7C3AED), // Violet
              ],
            ),
            const SizedBox(height: 30),
            FloatingCard(
              child: Column(
                children: [
                  const Text(
                    '🎭',
                    style: TextStyle(fontSize: 40),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Your Cinema in One App',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -0.5,
                      height: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 3,
                    width: 60,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF059669), Color(0xFF0891B2)],
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'All your favorite anime, movies, and series in one unified experience.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard('10K+', 'Movies'),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard('5K+', 'Series'),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard('1K+', 'Anime'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        decoration: const PageDecoration(
          contentMargin: EdgeInsets.zero,
          imagePadding: EdgeInsets.zero,
          fullScreen: true,
        ),
      ),
      PageViewModel(
        title: '',
        bodyWidget: Container(),
        image: Column(
          children: [
            const SizedBox(height: 20),
            CircularImageFrame.network(
              url: 'https://i.pinimg.com/originals/40/ff/45/40ff45a5ae70a855cf1292e8f2a8100c.gif',
              size: AppConstants.defaultImageSize,
              ringWidth: AppConstants.defaultRingWidth,
              ringColors: const [
                Color(0xFFEF4444), // Red
                Color(0xFFF97316), // Orange
                Color(0xFFFBBF24), // Amber
              ],
            ),
            const SizedBox(height: 30),
            FloatingCard(
              child: Column(
                children: [
                  const Text(
                    '🚀',
                    style: TextStyle(fontSize: 40),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Stream the Stories You Love',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -0.5,
                      height: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 3,
                    width: 60,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFEF4444), Color(0xFFF97316)],
                      ),
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Press play and dive into unlimited entertainment.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  _buildFeatureList(),
                ],
              ),
            ),
          ],
        ),
        decoration: const PageDecoration(
          contentMargin: EdgeInsets.zero,
          imagePadding: EdgeInsets.zero,
          fullScreen: true,
        ),
      ),
    ];

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFFEC4899)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'ON',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Boarding',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 20,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: AnimatedBackground(
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: IntroductionScreen(
              key: _introKey,
              globalBackgroundColor: Colors.transparent,
              pages: pages,
              dotsDecorator: DotsDecorator(
                size: const Size(12, 12),
                color: Colors.white.withOpacity(0.2),
                activeSize: const Size(40, 12),
                activeColor: Colors.white,
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25.0),
                ),
                spacing: const EdgeInsets.symmetric(horizontal: 6.0),
              ),
              showSkipButton: true,
              skip: Container(
                width: 80,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white.withOpacity(0.3)),
                ),
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              next: Container(
                width: 60,
                height: 60,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withOpacity(0.3)),
                ),
                child: const Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: Colors.white,
                ),
              ),
              done: Container(
                width: 120,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFEF4444), Color(0xFFF97316)],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFEF4444).withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.play_circle_filled,
                      color: Colors.white,
                      size: 18,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Start',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              curve: Curves.easeInOutCubic,
              onDone: () => _onDone(context),
              onSkip: _onSkip, // Modified: Now calls _onSkip method
              animationDuration: 500,
            ),
          ),
        ),
      ),
    );
  }
}

// Onboarding Manager
class OnboardingManager {
  static bool _hasSeenOnboarding = true;
  
  static bool get hasSeenOnboarding => _hasSeenOnboarding;
  
  static Future<void> loadOnboardingState() async {
    final prefs = await SharedPreferences.getInstance();
    _hasSeenOnboarding = prefs.getBool('ON_BOARDING') ?? true;
  }
  
  static Future<void> setOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('ON_BOARDING', false);
    _hasSeenOnboarding = false;
  }
}

// Main App Entry Point
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await OnboardingManager.loadOnboardingState();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Galleria App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Roboto',
      ),
      home: OnboardingManager.hasSeenOnboarding 
          ? const IntroScreen() 
          : GalleriaApp(tmdbService: TmdbService(apiKey: '30c5774aca8c2552da7fb92503b85324')),
    );
  }
}