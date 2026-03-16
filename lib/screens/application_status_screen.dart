import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ApplicationStatusScreen extends StatefulWidget {
  const ApplicationStatusScreen({super.key});

  @override
  State<ApplicationStatusScreen> createState() =>
      _ApplicationStatusScreenState();
}

class _ApplicationStatusScreenState extends State<ApplicationStatusScreen>
    with TickerProviderStateMixin {
  late AnimationController _timelineController;
  late Animation<double> _timelineAnim;
  int _currentStatus = 1; // 0=submitted, 1=review, 2=approved, 3=rejected

  final List<Map<String, dynamic>> _statusSteps = [
    {
      'title': 'Application Submitted',
      'desc': 'Your application has been received',
      'time': '13 Mar 2025, 11:41 PM',
      'icon': Icons.send_rounded,
      'color': Color(0xFF4CAF50),
    },
    {
      'title': 'Under Review',
      'desc': 'Our team is reviewing your details',
      'time': 'In progress',
      'icon': Icons.search_rounded,
      'color': Color(0xFFFF9800),
    },
    {
      'title': 'Document Verification',
      'desc': 'KYC documents being verified',
      'time': 'Pending',
      'icon': Icons.verified_outlined,
      'color': Color(0xFF2196F3),
    },
    {
      'title': 'Approved / Rejected',
      'desc': 'Final decision on your application',
      'time': 'Pending',
      'icon': Icons.check_circle_outline_rounded,
      'color': AppColors.primary,
    },
  ];

  @override
  void initState() {
    super.initState();
    _timelineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _timelineAnim =
        Tween<double>(begin: 0, end: 1).animate(_timelineController);
    _timelineController.forward();
  }

  @override
  void dispose() {
    _timelineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(child: _buildStatusCard()),
          SliverToBoxAdapter(child: _buildTimelineSection()),
          SliverToBoxAdapter(child: _buildApplicationDetails()),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      backgroundColor: Colors.white,
      floating: true,
      title: const Text('Application Status'),
      leading: const SizedBox.shrink(),
    );
  }

  Widget _buildStatusCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF9800), Color(0xFFFFB74D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withValues(alpha: 0.3),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Application ID',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '⏳ Under Review',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'AT-928371',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          const Divider(color: Colors.white24, height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildStatusStat('Submitted', '13 Mar 2025'),
              const SizedBox(width: 24),
              _buildStatusStat('Expected', 'Within 48 hrs'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11)),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Application Timeline', style: AppTextStyles.heading3),
          const SizedBox(height: 20),
          ...List.generate(
            _statusSteps.length,
            (index) => _buildTimelineTile(index),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineTile(int index) {
    final step = _statusSteps[index];
    final isCompleted = index < _currentStatus;
    final isActive = index == _currentStatus;
    final isLast = index == _statusSteps.length - 1;

    return AnimatedBuilder(
      animation: _timelineAnim,
      builder: (context, child) {
        return Opacity(
          opacity: _timelineAnim.value.clamp(
              0.0,
              (1 / _statusSteps.length * (index + 1))
                  .clamp(0.0, 1.0)),
          child: child,
        );
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? step['color']
                      : isActive
                          ? step['color'].withValues(alpha: 0.15)
                          : AppColors.lightGrey,
                  shape: BoxShape.circle,
                  border: isActive
                      ? Border.all(color: step['color'], width: 2)
                      : null,
                ),
                child: Icon(
                  step['icon'],
                  size: 18,
                  color: isCompleted
                      ? Colors.white
                      : isActive
                          ? step['color']
                          : AppColors.grey,
                ),
              ),
              if (!isLast)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  width: 2,
                  height: 50,
                  color: isCompleted ? step['color'] : AppColors.borderColor,
                ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    step['title'],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: isActive ? step['color'] : AppColors.dark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(step['desc'], style: AppTextStyles.caption),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? const Color(0xFFE8F5E9)
                          : isActive
                              ? const Color(0xFFFFF8E1)
                              : AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      step['time'],
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: isCompleted
                            ? Colors.green
                            : isActive
                                ? Colors.orange
                                : AppColors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationDetails() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Application Details', style: AppTextStyles.heading3),
          const SizedBox(height: 12),
          _buildDetailRow('Applicant', 'Partner User'),
          _buildDetailRow('Language', 'Hindi'),
          _buildDetailRow('Category', 'Entertainment'),
          _buildDetailRow('Submitted', '13 March 2025'),
          _buildDetailRow('Documents', '✓ All Uploaded'),
          _buildDetailRow('Bank Setup', '✓ Configured'),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.caption),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.dark,
            ),
          ),
        ],
      ),
    );
  }
}
