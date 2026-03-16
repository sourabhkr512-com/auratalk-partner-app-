import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';

class SubmissionScreen extends StatefulWidget {
  const SubmissionScreen({super.key});

  @override
  State<SubmissionScreen> createState() => _SubmissionScreenState();
}

class _SubmissionScreenState extends State<SubmissionScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;
  late AnimationController _particleController;
  bool _submitted = false;
  String _applicationId = '';
  int _loadingStep = 0;

  final List<String> _loadingMessages = [
    'Validating your information...',
    'Processing documents...',
    'Creating your partner profile...',
    'Sending confirmation...',
    'Application submitted! 🎉',
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    _scaleAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(_controller);
    _startSubmission();
  }

  void _startSubmission() async {
    // Simulate submission steps
    for (int i = 0; i < _loadingMessages.length; i++) {
      await Future.delayed(Duration(milliseconds: i == 4 ? 500 : 600));
      if (mounted) setState(() => _loadingStep = i);
    }
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      final id =
          'AT-${(DateTime.now().millisecondsSinceEpoch % 999999).toString().padLeft(6, '0')}';
      setState(() {
        _submitted = true;
        _applicationId = id;
      });
      _controller.forward();
      _particleController.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryVeryLight,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: _submitted ? _buildSuccessView() : _buildLoadingView(),
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.2),
                blurRadius: 20,
              ),
            ],
          ),
          child: const Center(
            child: SizedBox(
              width: 50,
              height: 50,
              child: CircularProgressIndicator(
                color: AppColors.primary,
                strokeWidth: 3,
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        const Text(
          'Submitting Application',
          style: AppTextStyles.heading3,
        ),
        const SizedBox(height: 24),
        ...List.generate(
          _loadingMessages.length,
          (index) => _buildLoadingStep(index),
        ),
      ],
    );
  }

  Widget _buildLoadingStep(int index) {
    final isCompleted = index < _loadingStep;
    final isActive = index == _loadingStep;
    return AnimatedOpacity(
      opacity: index <= _loadingStep ? 1.0 : 0.3,
      duration: const Duration(milliseconds: 400),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted
                    ? Colors.green
                    : isActive
                        ? AppColors.primary
                        : Colors.grey[300],
              ),
              child: isCompleted
                  ? const Icon(Icons.check, size: 12, color: Colors.white)
                  : isActive
                      ? const SizedBox(
                          width: 12,
                          height: 12,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : null,
            ),
            const SizedBox(width: 10),
            Text(
              _loadingMessages[index],
              style: TextStyle(
                fontSize: 13,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                color: isActive ? AppColors.dark : AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessView() {
    return ScaleTransition(
      scale: _scaleAnim,
      child: FadeTransition(
        opacity: _fadeAnim,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildCelebrationIcon(),
            const SizedBox(height: 24),
            const Text(
              'Application Submitted! 🎉',
              style: AppTextStyles.heading2,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const Text(
              'Congratulations! Your partner application has been successfully submitted. Our team will contact you within 48 hours.',
              style: AppTextStyles.body,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            _buildApplicationIDCard(),
            const SizedBox(height: 24),
            _buildStepsPreview(),
            const SizedBox(height: 32),
            _buildGoHomeButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildCelebrationIcon() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withValues(alpha: 0.1),
                AppColors.primaryLight.withValues(alpha: 0.2),
              ],
            ),
          ),
        ),
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.4),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            Icons.check_rounded,
            color: Colors.white,
            size: 48,
          ),
        ),
        // Decorative sparkles
        Positioned(
          top: 0,
          right: 10,
          child: Text('✨', style: TextStyle(fontSize: 20)),
        ),
        Positioned(
          bottom: 0,
          left: 10,
          child: Text('🌟', style: TextStyle(fontSize: 16)),
        ),
      ],
    );
  }

  Widget _buildApplicationIDCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Application ID',
            style: TextStyle(fontSize: 12, color: AppColors.grey),
          ),
          const SizedBox(height: 8),
          Text(
            _applicationId,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.primary,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '⏳ Under Review',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFFE65100),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepsPreview() {
    final steps = [
      {'step': '01', 'title': 'Application Received', 'done': true},
      {'step': '02', 'title': 'Team Contact (48 hrs)', 'done': false},
      {'step': '03', 'title': 'Onboarding Meeting', 'done': false},
      {'step': '04', 'title': 'Start Earning!', 'done': false},
    ];
    return Column(
      children: steps.asMap().entries.map((entry) {
        final index = entry.key;
        final step = entry.value;
        return Row(
          children: [
            Column(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: step['done'] == true
                        ? AppColors.primary
                        : Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: step['done'] == true
                          ? AppColors.primary
                          : AppColors.borderColor,
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: step['done'] == true
                        ? const Icon(Icons.check, size: 16, color: Colors.white)
                        : Text(
                            step['step'] as String,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: AppColors.grey,
                            ),
                          ),
                  ),
                ),
                if (index < steps.length - 1)
                  Container(width: 2, height: 24, color: AppColors.borderColor),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Text(
                  step['title'] as String,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: step['done'] == true
                        ? FontWeight.w700
                        : FontWeight.w400,
                    color: step['done'] == true
                        ? AppColors.primary
                        : AppColors.dark,
                  ),
                ),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildGoHomeButton() {
    return Container(
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const HomeScreen()),
              (route) => false,
            );
          },
          child: const Center(
            child: Text('Go to Home', style: AppTextStyles.button),
          ),
        ),
      ),
    );
  }
}
