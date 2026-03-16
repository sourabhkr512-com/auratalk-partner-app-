import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'welcome_screen.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen>
    with TickerProviderStateMixin {
  String? _selectedLanguage;
  late AnimationController _entranceController;
  late Animation<Offset> _slideAnim;
  late Animation<double> _fadeAnim;

  final List<Map<String, dynamic>> _languages = [
    {
      'name': 'Hindi',
      'native': 'हिन्दी',
      'code': 'hi',
      'icon': '🕌',
      'landmarks': ['Taj Mahal', 'Ganesh', 'Hawa Mahal'],
      'color': const Color(0xFFFFF0ED),
      'selectedColor': const Color(0xFFFFE4DE),
    },
    {
      'name': 'Tamil',
      'native': 'தமிழ்',
      'code': 'ta',
      'icon': '🏛️',
      'landmarks': ['Temple', 'Coconut Tree', 'Lamp'],
      'color': const Color(0xFFF5F5F5),
      'selectedColor': const Color(0xFFE8E8E8),
    },
    {
      'name': 'Telugu',
      'native': 'తెలుగు',
      'code': 'te',
      'icon': '🏰',
      'landmarks': ['Charminar', 'Statue', 'Fort'],
      'color': const Color(0xFFF5F5F5),
      'selectedColor': const Color(0xFFE8E8E8),
    },
  ];

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOutCubic,
    ));
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(_entranceController);
    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: SlideTransition(
            position: _slideAnim,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.xl),
                  const Text(
                    'Choose language',
                    style: AppTextStyles.heading2,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Expanded(
                    child: ListView.separated(
                      itemCount: _languages.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: AppSpacing.sm),
                      itemBuilder: (context, index) {
                        final lang = _languages[index];
                        final isSelected = _selectedLanguage == lang['code'];
                        return _buildLanguageTile(lang, isSelected, index);
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _buildContinueButton(),
                  const SizedBox(height: AppSpacing.md),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageTile(
      Map<String, dynamic> lang, bool isSelected, int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: isSelected ? lang['selectedColor'] : lang['color'],
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: isSelected ? AppColors.primary : Colors.transparent,
          width: 2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: () => setState(() => _selectedLanguage = lang['code']),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.md,
            ),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.borderColor,
                      width: 2,
                    ),
                    color: isSelected ? AppColors.primary : Colors.white,
                  ),
                  child: isSelected
                      ? const Icon(
                          Icons.check,
                          size: 14,
                          color: Colors.white,
                        )
                      : null,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${lang['name']} (${lang['native']})',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.dark,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected) _buildLandmarkIllustration(lang['code']),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLandmarkIllustration(String code) {
    return SizedBox(
      width: 120,
      height: 60,
      child: CustomPaint(
        painter: LandmarkPainter(code: code),
      ),
    );
  }

  Widget _buildContinueButton() {
    final isEnabled = _selectedLanguage != null;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        gradient: isEnabled ? AppColors.primaryGradient : null,
        color: isEnabled ? null : AppColors.primaryLight.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(AppRadius.xxl),
        boxShadow: isEnabled
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.xxl),
          onTap: isEnabled
              ? () {
                  Navigator.of(context).pushReplacement(
                    PageRouteBuilder(
                      pageBuilder: (_, __, ___) => const WelcomeScreen(),
                      transitionsBuilder: (_, anim, __, child) =>
                          SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(1, 0),
                          end: Offset.zero,
                        ).animate(anim),
                        child: child,
                      ),
                      transitionDuration: const Duration(milliseconds: 400),
                    ),
                  );
                }
              : null,
          child: const Center(
            child: Text('Continue', style: AppTextStyles.button),
          ),
        ),
      ),
    );
  }
}

// Custom painter for landmark illustrations
class LandmarkPainter extends CustomPainter {
  final String code;
  LandmarkPainter({required this.code});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFFE8624A).withValues(alpha: 0.7);

    if (code == 'hi') {
      // Draw Taj Mahal silhouette
      _drawTajMahal(canvas, size, paint);
    } else if (code == 'ta') {
      // Draw Tamil temple silhouette
      paint.color = Colors.grey.withValues(alpha: 0.6);
      _drawTemple(canvas, size, paint);
    } else {
      // Draw Charminar-like silhouette
      paint.color = Colors.grey.withValues(alpha: 0.6);
      _drawCharminar(canvas, size, paint);
    }
  }

  void _drawTajMahal(Canvas canvas, Size size, Paint paint) {
    final path = Path();
    final w = size.width;
    final h = size.height;
    // Main dome
    path.moveTo(w * 0.5, h * 0.05);
    path.quadraticBezierTo(w * 0.65, h * 0.1, w * 0.65, h * 0.3);
    path.lineTo(w * 0.35, h * 0.3);
    path.quadraticBezierTo(w * 0.35, h * 0.1, w * 0.5, h * 0.05);
    // Main body
    path.moveTo(w * 0.3, h * 0.3);
    path.lineTo(w * 0.7, h * 0.3);
    path.lineTo(w * 0.7, h * 0.9);
    path.lineTo(w * 0.3, h * 0.9);
    path.close();
    // Minarets
    final path2 = Path()
      ..addRect(Rect.fromLTWH(w * 0.1, h * 0.25, w * 0.08, h * 0.65))
      ..addRect(Rect.fromLTWH(w * 0.82, h * 0.25, w * 0.08, h * 0.65));
    canvas.drawPath(path, paint);
    canvas.drawPath(path2, paint);
  }

  void _drawTemple(Canvas canvas, Size size, Paint paint) {
    final w = size.width;
    final h = size.height;
    // Gopuram base
    final path = Path()
      ..moveTo(w * 0.3, h * 0.9)
      ..lineTo(w * 0.25, h * 0.5)
      ..lineTo(w * 0.5, h * 0.05)
      ..lineTo(w * 0.75, h * 0.5)
      ..lineTo(w * 0.7, h * 0.9)
      ..close();
    canvas.drawPath(path, paint);
    // Palm trees
    final treePaint = Paint()..color = Colors.grey.withValues(alpha: 0.5);
    canvas.drawRect(
        Rect.fromLTWH(w * 0.05, h * 0.5, w * 0.05, h * 0.4), treePaint);
    canvas.drawRect(
        Rect.fromLTWH(w * 0.9, h * 0.5, w * 0.05, h * 0.4), treePaint);
  }

  void _drawCharminar(Canvas canvas, Size size, Paint paint) {
    final w = size.width;
    final h = size.height;
    // Central arch
    final path = Path()
      ..addRect(Rect.fromLTWH(w * 0.35, h * 0.2, w * 0.3, h * 0.7));
    // 4 minarets
    for (var i = 0; i < 4; i++) {
      final x = i < 2 ? w * 0.05 + i * w * 0.25 : w * 0.55 + (i - 2) * w * 0.25;
      canvas.drawRect(Rect.fromLTWH(x, h * 0.1, w * 0.12, h * 0.8), paint);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
