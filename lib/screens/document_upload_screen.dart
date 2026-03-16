import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'bank_details_screen.dart';

class DocumentUploadScreen extends StatefulWidget {
  const DocumentUploadScreen({super.key});

  @override
  State<DocumentUploadScreen> createState() => _DocumentUploadScreenState();
}

class _DocumentUploadScreenState extends State<DocumentUploadScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  bool _selfieUploaded = false;
  bool _idFrontUploaded = false;
  bool _idBackUploaded = false;
  bool _isLoading = false;
  double _uploadProgress = 0.0;

  late AnimationController _pulseController;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.95, end: 1.05)
        .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  bool get _allUploaded =>
      _selfieUploaded && _idFrontUploaded && _idBackUploaded;

  void _simulateUpload(String type) async {
    setState(() => _isLoading = true);
    for (double i = 0; i <= 1.0; i += 0.1) {
      await Future.delayed(const Duration(milliseconds: 80));
      if (mounted) setState(() => _uploadProgress = i);
    }
    await Future.delayed(const Duration(milliseconds: 200));
    if (mounted) {
      setState(() {
        _isLoading = false;
        _uploadProgress = 0;
        if (type == 'selfie') _selfieUploaded = true;
        if (type == 'front') _idFrontUploaded = true;
        if (type == 'back') _idBackUploaded = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Document Upload (KYC)'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildSelfieSection(),
            const SizedBox(height: 16),
            _buildDocumentSection(
              'ID Card - Front',
              'Aadhar / PAN / Passport (Front Side)',
              Icons.credit_card_rounded,
              _idFrontUploaded,
              () => _simulateUpload('front'),
            ),
            const SizedBox(height: 16),
            _buildDocumentSection(
              'ID Card - Back',
              'Aadhar / PAN / Passport (Back Side)',
              Icons.credit_card_outlined,
              _idBackUploaded,
              () => _simulateUpload('back'),
            ),
            const SizedBox(height: 16),
            if (_isLoading) _buildProgressBar(),
            const SizedBox(height: 24),
            _buildNextButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryVeryLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primaryLight.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.security_rounded,
                color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'KYC Verification',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: AppColors.dark,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Your documents are securely encrypted and stored',
                  style: TextStyle(fontSize: 11, color: AppColors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelfieSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Text(
            'Take a Selfie',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.dark,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Don't worry, this photo won't appear on your profile",
            style: TextStyle(fontSize: 11, color: AppColors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ScaleTransition(
            scale: _selfieUploaded ? const AlwaysStoppedAnimation(1) : _pulseAnim,
            child: GestureDetector(
              onTap: () => _simulateUpload('selfie'),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _selfieUploaded
                      ? AppColors.primary.withValues(alpha: 0.1)
                      : Colors.grey[300],
                  border: Border.all(
                    color: _selfieUploaded
                        ? AppColors.primary
                        : Colors.grey[400]!,
                    width: 3,
                  ),
                ),
                child: _selfieUploaded
                    ? const Icon(Icons.check_circle_rounded,
                        color: AppColors.primary, size: 50)
                    : const Icon(Icons.camera_alt_rounded,
                        color: Colors.grey, size: 40),
              ),
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => _simulateUpload('selfie'),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: AppColors.primary),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.camera_alt_outlined,
                      color: AppColors.primary, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    _selfieUploaded ? 'Retake Selfie' : 'Open Camera',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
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

  Widget _buildDocumentSection(
    String title,
    String subtitle,
    IconData icon,
    bool isUploaded,
    VoidCallback onTap,
  ) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isUploaded ? AppColors.primaryVeryLight : AppColors.lightGrey,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isUploaded ? AppColors.primary : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: isUploaded
                  ? AppColors.primary.withValues(alpha: 0.1)
                  : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: isUploaded
                ? const Icon(Icons.check_circle_rounded,
                    color: AppColors.primary, size: 28)
                : Icon(icon, color: AppColors.grey, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: isUploaded ? AppColors.primary : AppColors.dark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: const TextStyle(fontSize: 11, color: AppColors.grey)),
                if (isUploaded)
                  const Padding(
                    padding: EdgeInsets.only(top: 4),
                    child: Text(
                      '✓ Uploaded successfully',
                      style: TextStyle(
                          fontSize: 11,
                          color: Colors.green,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                gradient: isUploaded ? null : AppColors.primaryGradient,
                color: isUploaded ? Colors.white : null,
                borderRadius: BorderRadius.circular(20),
                border: isUploaded
                    ? Border.all(color: AppColors.primary)
                    : null,
              ),
              child: Text(
                isUploaded ? 'Change' : 'Upload',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isUploaded ? AppColors.primary : Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Column(
      children: [
        const Row(
          children: [
            Icon(Icons.upload_rounded, color: AppColors.primary, size: 16),
            SizedBox(width: 6),
            Text(
              'Uploading...',
              style: TextStyle(fontSize: 12, color: AppColors.grey),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: _uploadProgress,
          backgroundColor: AppColors.lightGrey,
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(4),
          minHeight: 8,
        ),
      ],
    );
  }

  Widget _buildNextButton() {
    return Container(
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        gradient: _allUploaded ? AppColors.primaryGradient : null,
        color: _allUploaded ? null : AppColors.primaryLight.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(30),
        boxShadow: _allUploaded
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
          onTap: _allUploaded
              ? () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const BankDetailsScreen(),
                  ));
                }
              : null,
          child: Center(
            child: Text(
              _allUploaded
                  ? 'Continue to Bank Details'
                  : 'Upload All Documents First',
              style: AppTextStyles.button,
            ),
          ),
        ),
      ),
    );
  }
}
