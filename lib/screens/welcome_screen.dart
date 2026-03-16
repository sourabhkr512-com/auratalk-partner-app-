import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _scrollController;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnim;
  final ScrollController _listScrollController = ScrollController();

  final List<Map<String, dynamic>> _partners = [
    {'amount': '₹12,000', 'color': Color(0xFFFFF0ED)},
    {'amount': '₹10,000', 'color': Color(0xFFFFF5E6)},
    {'amount': '₹15,000', 'color': Color(0xFFF0F0FF)},
    {'amount': '₹20,000', 'color': Color(0xFFE8F5E9)},
    {'amount': '₹18,000', 'color': Color(0xFFFFF8E1)},
    {'amount': '₹22,000', 'color': Color(0xFFFCE4EC)},
    {'amount': '₹9,000', 'color': Color(0xFFE3F2FD)},
    {'amount': '₹24,000', 'color': Color(0xFFFFF0ED)},
    {'amount': '₹16,000', 'color': Color(0xFFF3E5F5)},
    {'amount': '₹12,000', 'color': Color(0xFFE8F5E9)},
    {'amount': '₹10,000', 'color': Color(0xFFFFF5E6)},
    {'amount': '₹15,000', 'color': Color(0xFFF0F0FF)},
  ];

  @override
  void initState() {
    super.initState();
    _scrollController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(_fadeController);
    _fadeController.forward();

    _scrollController.addListener(() {
      if (_listScrollController.hasClients) {
        final maxScroll = _listScrollController.position.maxScrollExtent;
        _listScrollController
            .jumpTo(_scrollController.value * maxScroll);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _fadeController.dispose();
    _listScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FadeTransition(
        opacity: _fadeAnim,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                controller: _listScrollController,
                child: Column(
                  children: [
                    _buildPartnerGrid(),
                    _buildBrandSection(),
                  ],
                ),
              ),
            ),
            _buildBottomSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildPartnerGrid() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 0),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 0.75,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: _partners.length,
        itemBuilder: (context, index) {
          return _buildPartnerCard(_partners[index], index);
        },
      ),
    );
  }

  Widget _buildPartnerCard(Map<String, dynamic> partner, int index) {
    final avatarColors = [
      const Color(0xFFFFB3A7),
      const Color(0xFFFFCB8D),
      const Color(0xFFA8D8EA),
      const Color(0xFFB8D8B8),
      const Color(0xFFD4B8E0),
      const Color(0xFFFFD4A8),
    ];
    return Container(
      decoration: BoxDecoration(
        color: partner['color'],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    avatarColors[index % avatarColors.length],
                    avatarColors[index % avatarColors.length].withValues(alpha: 0.6),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.person_rounded,
                  size: 40,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE082),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: Column(
              children: [
                Text(
                  partner['amount'],
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF5D4037),
                  ),
                ),
                const Text(
                  'Earned This month',
                  style: TextStyle(
                    fontSize: 8,
                    color: Color(0xFF795548),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBrandSection() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text(
                    'AT',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: 'Aura',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFE8624A),
                      ),
                    ),
                    TextSpan(
                      text: 'talk',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Join Auratalk',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'and make your life easier',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      child: Column(
        children: [
          _buildContinueButton(),
        ],
      ),
    );
  }

  Widget _buildContinueButton() {
    return Container(
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(AppRadius.xxl),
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
          borderRadius: BorderRadius.circular(AppRadius.xxl),
          onTap: () {
            Navigator.of(context).push(
              PageRouteBuilder(
                pageBuilder: (_, __, ___) => const LoginScreen(),
                transitionsBuilder: (_, anim, __, child) => SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1, 0),
                    end: Offset.zero,
                  ).animate(anim),
                  child: child,
                ),
                transitionDuration: const Duration(milliseconds: 400),
              ),
            );
          },
          child: const Center(
            child: Text('Continue', style: AppTextStyles.button),
          ),
        ),
      ),
    );
  }
}
