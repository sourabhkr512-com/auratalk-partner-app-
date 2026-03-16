import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  int? _expandedIndex;
  final _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Map<String, dynamic>> _faqs = [
    {
      'q': 'How much can I earn as a partner?',
      'a': 'Top partners consistently earn between ₹40,000 to ₹80,000 per month. Earnings depend on hours online, content quality, and engagement. With 12 hours daily, you can earn ₹75,000–₹90,000.',
    },
    {
      'q': 'When will I receive my payments?',
      'a': 'Payments are processed every 10 days directly to your registered bank account or UPI ID. Minimum payout is ₹500.',
    },
    {
      'q': 'How long does the approval process take?',
      'a': 'Our team will contact you within 48 hours of application submission. The complete onboarding process takes 3–5 business days.',
    },
    {
      'q': 'What documents are required for KYC?',
      'a': 'You need: (1) A selfie photo, (2) Government ID front (Aadhar/PAN/Passport), and (3) Government ID back. All documents are encrypted and securely stored.',
    },
    {
      'q': 'Can I work from home?',
      'a': 'Yes! Auratalk is 100% work from home. You just need a smartphone and internet connection. No special equipment required.',
    },
    {
      'q': 'What is the minimum time commitment?',
      'a': 'Minimum 4 hours per week. For best earnings, we recommend being online 8–12 hours daily.',
    },
    {
      'q': 'How do virtual gifts work?',
      'a': 'Listeners send virtual gifts during your voice sessions. These gifts convert to real money and are added to your earnings balance.',
    },
    {
      'q': 'Can I refer other partners?',
      'a': 'Yes! The Auratalk referral program lets you earn additional bonuses for every active partner you refer. Details are available in the app.',
    },
  ];

  List<Map<String, dynamic>> get _filteredFaqs {
    if (_searchQuery.isEmpty) return _faqs;
    return _faqs
        .where((faq) =>
            faq['q']
                .toLowerCase()
                .contains(_searchQuery.toLowerCase()) ||
            faq['a']
                .toLowerCase()
                .contains(_searchQuery.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(child: _buildContactSection()),
          SliverToBoxAdapter(child: _buildQuickHelp()),
          SliverToBoxAdapter(child: _buildFAQSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      backgroundColor: Colors.white,
      floating: true,
      leading: const SizedBox.shrink(),
      title: const Text('Help & Support'),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: TextField(
            controller: _searchController,
            onChanged: (v) => setState(() => _searchQuery = v),
            decoration: InputDecoration(
              hintText: 'Search FAQs...',
              hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
              prefixIcon: const Icon(Icons.search_rounded,
                  color: AppColors.primary, size: 20),
              suffixIcon: _searchQuery.isNotEmpty
                  ? GestureDetector(
                      onTap: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                      child: const Icon(Icons.clear_rounded,
                          size: 18, color: Colors.grey),
                    )
                  : null,
              filled: true,
              fillColor: AppColors.lightGrey,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactSection() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Need Help?',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Our support team is here for you',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildContactButton(
                Icons.email_outlined,
                'Email Us',
                'help@auratalk.app',
              ),
              const SizedBox(width: 10),
              _buildContactButton(
                Icons.chat_bubble_outline_rounded,
                'WhatsApp',
                'Quick Support',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContactButton(
      IconData icon, String title, String subtitle) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Opening $title...'),
              backgroundColor: AppColors.primary,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              margin: const EdgeInsets.all(16),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 22),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickHelp() {
    final topics = [
      {'icon': Icons.currency_rupee_rounded, 'title': 'Earnings'},
      {'icon': Icons.account_balance_outlined, 'title': 'Payments'},
      {'icon': Icons.verified_outlined, 'title': 'KYC'},
      {'icon': Icons.mic_rounded, 'title': 'Voice Rooms'},
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Quick Help', style: AppTextStyles.heading3),
          const SizedBox(height: 12),
          Row(
            children: topics
                .map((topic) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: GestureDetector(
                          onTap: () {
                            setState(() =>
                                _searchQuery = topic['title'] as String);
                            _searchController.text = topic['title'] as String;
                          },
                          child: Container(
                            padding:
                                const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: AppColors.lightGrey,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  topic['icon'] as IconData,
                                  color: AppColors.primary,
                                  size: 22,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  topic['title'] as String,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Frequently Asked Questions',
                  style: AppTextStyles.heading3),
              Text(
                '${_filteredFaqs.length} results',
                style: AppTextStyles.caption,
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_filteredFaqs.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Icon(Icons.search_off_rounded,
                        size: 48, color: AppColors.grey),
                    const SizedBox(height: 8),
                    const Text('No results found',
                        style: AppTextStyles.body),
                  ],
                ),
              ),
            )
          else
            ...List.generate(
              _filteredFaqs.length,
              (index) => _buildFAQItem(index),
            ),
          const SizedBox(height: 20),
          _buildContactFooter(),
        ],
      ),
    );
  }

  Widget _buildFAQItem(int index) {
    final faq = _filteredFaqs[index];
    final isExpanded = _expandedIndex == index;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isExpanded ? AppColors.primaryVeryLight : AppColors.lightGrey,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isExpanded ? AppColors.primary.withValues(alpha: 0.3) : Colors.transparent,
        ),
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12),
            ),
            onTap: () =>
                setState(() => _expandedIndex = isExpanded ? null : index),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      faq['q'],
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isExpanded ? AppColors.primary : AppColors.dark,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: isExpanded ? AppColors.primary : AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: Column(
                children: [
                  const Divider(color: AppColors.borderColor, height: 1),
                  const SizedBox(height: 10),
                  Text(
                    faq['a'],
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.grey,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
            crossFadeState: isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
        ],
      ),
    );
  }

  Widget _buildContactFooter() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          const Text(
            'Still have questions?',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 14,
              color: AppColors.dark,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Contact us at help@auratalk.app\nAddress: 1203, 22nd Cross Rd, HSR Layout, Bengaluru 560102',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.grey,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            height: 44,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: () {},
                child: const Center(
                  child: Text(
                    'Send Message',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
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
