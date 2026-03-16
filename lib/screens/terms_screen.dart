import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'submission_screen.dart';

class TermsScreen extends StatefulWidget {
  const TermsScreen({super.key});

  @override
  State<TermsScreen> createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> {
  bool _hasScrolled = false;
  bool _isAccepted = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.offset >=
          _scrollController.position.maxScrollExtent * 0.8) {
        if (!_hasScrolled) setState(() => _hasScrolled = true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTermsHeader(),
                  const SizedBox(height: 20),
                  ..._buildTermsSections(),
                  const SizedBox(height: 20),
                  _buildScrollHint(),
                ],
              ),
            ),
          ),
          _buildBottomSection(),
        ],
      ),
    );
  }

  Widget _buildTermsHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryVeryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.gavel_rounded,
                    color: AppColors.primary, size: 20),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Auratalk Partner Agreement',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: AppColors.dark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Last updated: March 2025',
            style: TextStyle(fontSize: 11, color: AppColors.grey),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildTermsSections() {
    final sections = [
      {
        'title': '1. Partner Eligibility',
        'content':
            'To become an Auratalk Partner, you must be at least 18 years of age, possess a valid Indian phone number, and complete the full KYC verification process. Partners must maintain genuine, engaging content that aligns with our community guidelines.'
      },
      {
        'title': '2. Revenue Sharing & Payments',
        'content':
            'Partners earn through voice room hosting, virtual gifts, sponsored events, and premium content. Payments are processed every 10 days directly to your registered bank account or UPI ID. Minimum payout threshold is ₹500. Auratalk retains a platform fee of 30% on all earnings.'
      },
      {
        'title': '3. Content Guidelines',
        'content':
            'All content must be respectful, legal, and appropriate for general audiences. Strictly prohibited: adult content, hate speech, misinformation, copyright violations. Auratalk reserves the right to remove content and suspend accounts violating these guidelines.'
      },
      {
        'title': '4. Data Privacy & Security',
        'content':
            'Your personal and financial data is encrypted and stored securely. We do not share your data with third parties except for payment processing. You have the right to request data deletion at any time by contacting support@auratalk.com.'
      },
      {
        'title': '5. Partner Obligations',
        'content':
            'Partners must maintain a minimum activity of 4 hours per week on the platform. You are responsible for reporting accurate income for tax purposes. Partners must not engage in artificial inflation of earnings or follower counts.'
      },
      {
        'title': '6. Termination Policy',
        'content':
            'Either party may terminate the partnership with 30 days written notice. Immediate termination may occur for violations of community guidelines, fraudulent activity, or legal compliance issues. Pending earnings will be paid within 15 days of termination.'
      },
      {
        'title': '7. Intellectual Property',
        'content':
            'You retain ownership of content you create. By posting on Auratalk, you grant us a non-exclusive license to display, distribute, and promote your content on the platform and in marketing materials.'
      },
      {
        'title': '8. Dispute Resolution',
        'content':
            'Any disputes shall be resolved through binding arbitration in Bangalore, Karnataka, India. The governing law is Indian law. Contact help@auratalk.app for any concerns before initiating formal proceedings.'
      },
    ];

    return sections
        .map((section) => _buildTermsSection(
              section['title']!,
              section['content']!,
            ))
        .toList();
  }

  Widget _buildTermsSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.dark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.grey,
              height: 1.6,
            ),
          ),
          const Divider(color: AppColors.borderColor, height: 24),
        ],
      ),
    );
  }

  Widget _buildScrollHint() {
    if (_hasScrolled) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.warning.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Row(
        children: [
          Icon(Icons.swipe_down_rounded, color: AppColors.warning, size: 18),
          SizedBox(width: 8),
          Text(
            'Please scroll to read all terms',
            style: TextStyle(fontSize: 12, color: AppColors.warning),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => setState(() => _isAccepted = !_isAccepted),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: _isAccepted ? AppColors.primary : Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: _isAccepted
                          ? AppColors.primary
                          : AppColors.borderColor,
                      width: 2,
                    ),
                  ),
                  child: _isAccepted
                      ? const Icon(Icons.check, size: 14, color: Colors.white)
                      : null,
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'I have read and agree to the Terms & Conditions and Privacy Policy of Auratalk Partner Program.',
                    style: TextStyle(fontSize: 12, color: AppColors.dark, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            height: 54,
            decoration: BoxDecoration(
              gradient: _isAccepted ? AppColors.primaryGradient : null,
              color: _isAccepted
                  ? null
                  : AppColors.primaryLight.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(30),
              boxShadow: _isAccepted
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : [],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(30),
                onTap: _isAccepted
                    ? () {
                        Navigator.of(context).push(MaterialPageRoute(
                          builder: (_) => const SubmissionScreen(),
                        ));
                      }
                    : null,
                child: const Center(
                  child: Text(
                    'Accept & Submit Application',
                    style: AppTextStyles.button,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
