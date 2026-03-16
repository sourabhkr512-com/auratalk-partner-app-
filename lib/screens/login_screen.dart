import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final TextEditingController _phoneController = TextEditingController();
  final FocusNode _phoneFocus = FocusNode();
  bool _termsAccepted = true;
  bool _isLoading = false;
  late AnimationController _slideController;
  late Animation<Offset> _slideAnim;

  final List<Map<String, dynamic>> _partners = [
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
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
    _slideController.forward();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _phoneFocus.dispose();
    _slideController.dispose();
    super.dispose();
  }

  bool get _isFormValid =>
      _phoneController.text.length == 10 && _termsAccepted;

  void _sendOTP() async {
    if (!_isFormValid) return;
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() => _isLoading = false);
      Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) =>
              OTPScreen(phoneNumber: _phoneController.text),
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
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Background scrollable partner grid
          Expanded(
            flex: 2,
            child: Stack(
              children: [
                _buildPartnerGrid(),
                // Gradient overlay
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: 60,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.white.withValues(alpha: 0),
                          Colors.white,
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Login form
          SlideTransition(
            position: _slideAnim,
            child: _buildLoginForm(),
          ),
        ],
      ),
    );
  }

  Widget _buildPartnerGrid() {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.75,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: _partners.length,
      itemBuilder: (context, index) {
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
            color: _partners[index]['color'],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: avatarColors[index % avatarColors.length],
                  ),
                  child: Center(
                    child: Icon(
                      Icons.person_rounded,
                      size: 36,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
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
                      _partners[index]['amount'],
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF5D4037),
                      ),
                    ),
                    const Text(
                      'Earned This month',
                      style: TextStyle(fontSize: 7, color: Color(0xFF795548)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLoginForm() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text(
              'Login or Signup',
              style: AppTextStyles.heading2,
            ),
          ),
          const SizedBox(height: 20),
          _buildPhoneInput(),
          const SizedBox(height: 16),
          _buildTermsRow(),
          const SizedBox(height: 20),
          _buildSendOTPButton(),
        ],
      ),
    );
  }

  Widget _buildPhoneInput() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: _phoneFocus.hasFocus
              ? AppColors.primary
              : AppColors.borderColor,
          width: _phoneFocus.hasFocus ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(color: AppColors.borderColor),
              ),
            ),
            child: Row(
              children: [
                Image.network(
                  'https://flagcdn.com/w20/in.png',
                  width: 24,
                  height: 16,
                  errorBuilder: (_, __, ___) =>
                      const Text('🇮🇳', style: TextStyle(fontSize: 18)),
                ),
                const SizedBox(width: 8),
                const Text(
                  '+91',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.dark,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: TextField(
              controller: _phoneController,
              focusNode: _phoneFocus,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                hintText: 'Enter your phone number',
                hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16),
              ),
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.dark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTermsRow() {
    return Row(
      children: [
        InkWell(
          onTap: () => setState(() => _termsAccepted = !_termsAccepted),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: _termsAccepted ? AppColors.primary : Colors.white,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color:
                    _termsAccepted ? AppColors.primary : AppColors.borderColor,
              ),
            ),
            child: _termsAccepted
                ? const Icon(Icons.check, size: 14, color: Colors.white)
                : null,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: RichText(
            text: const TextSpan(
              style: TextStyle(fontSize: 12, color: AppColors.grey),
              children: [
                TextSpan(text: 'By signing up, you accept our '),
                TextSpan(
                  text: 'Terms & Conditions',
                  style: TextStyle(
                    color: AppColors.dark,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                  ),
                ),
                TextSpan(text: ' and '),
                TextSpan(
                  text: 'Privacy Policy',
                  style: TextStyle(
                    color: AppColors.dark,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSendOTPButton() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        gradient: _isFormValid ? AppColors.primaryGradient : null,
        color: _isFormValid
            ? null
            : AppColors.primaryLight.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(AppRadius.xxl),
        boxShadow: _isFormValid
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
          onTap: _isLoading ? null : _sendOTP,
          child: Center(
            child: _isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : const Text('Continue', style: AppTextStyles.button),
          ),
        ),
      ),
    );
  }
}
