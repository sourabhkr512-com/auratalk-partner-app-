# Auratalk Partner Onboarding App

## 📱 App Overview
A complete Flutter-based Partner Onboarding app for Auratalk — a voice platform for Indian creators.  
Inspired by VoiceClub Partner Onboarding with a coral/salmon color scheme.

---

## 🎨 Design
- **Brand Color**: `#E8624A` (Coral Red)
- **Font**: Poppins (with Google Fonts fallback)
- **Style**: Material 3, modern Indian app aesthetic

---

## 📁 Project Structure

```
lib/
├── main.dart
├── theme/
│   └── app_theme.dart          # Colors, text styles, spacing constants
└── screens/
    ├── splash_screen.dart       # Animated splash with AT logo
    ├── language_screen.dart     # Hindi/Tamil/Telugu selector with landmarks
    ├── welcome_screen.dart      # Partner earnings showcase + Join screen
    ├── login_screen.dart        # Phone number input with +91
    ├── otp_screen.dart          # 6-box OTP verification
    ├── home_screen.dart         # Main dashboard with bottom nav
    ├── application_form_screen.dart  # 3-step partner application
    ├── document_upload_screen.dart   # KYC selfie + ID upload
    ├── bank_details_screen.dart      # Bank/UPI setup
    ├── terms_screen.dart        # Scrollable T&C + acceptance
    ├── submission_screen.dart   # Animated submission + success
    ├── application_status_screen.dart # Timeline status tracker
    ├── profile_screen.dart      # User profile + settings
    └── help_screen.dart         # FAQ accordion + support contact
```

---

## 🚀 How to Run

### Prerequisites
- Flutter SDK 3.0+
- Android Studio / VS Code
- Android device/emulator (API 21+) or iOS device/simulator

### Steps

```bash
# 1. Clone or extract project
cd auratalk

# 2. Get dependencies
flutter pub get

# 3. Run the app
flutter run

# 4. Build APK
flutter build apk --release

# 5. Build for iOS
flutter build ios --release
```

---

## 📱 Screens & Modules

| Screen | Description |
|--------|-------------|
| Splash Screen | Fade-in AT logo, brand animation, auto-navigate |
| Language Selection | Hindi/Tamil/Telugu with landmark illustrations |
| Welcome / Join Screen | Scrolling partner cards with earnings |
| Login Screen | +91 phone number input with T&C |
| OTP Verification | 6-box OTP with auto-focus & timer |
| Home Dashboard | Hero banner, benefits, testimonials |
| Application Form | 3-step: Personal → Contact → Agency info |
| Document Upload | Selfie + ID card front/back with progress |
| Bank Details | Bank account / UPI with IFSC validation |
| Terms & Conditions | Scrollable legal document with acceptance |
| Submission Screen | Animated loading steps + success celebration |
| Application Status | Timeline tracker with step animations |
| Profile Screen | Edit profile, stats, settings, logout |
| Help & Support | FAQ accordion, search, contact options |

---

## 🔧 Key Dependencies

```yaml
google_fonts: ^6.1.0        # Poppins font
pin_code_fields: ^8.0.1     # OTP input
shared_preferences: ^2.2.2  # Token storage
image_picker: ^1.0.7        # Camera/gallery
flutter_animate: ^4.5.0     # Animations
percent_indicator: ^4.2.3   # Progress bars
timeline_tile: ^2.0.0       # Status timeline
```

---

## 🌐 API Integration Points

| Endpoint | Description |
|----------|-------------|
| POST /api/send-otp | Send OTP to mobile |
| POST /api/verify-otp | Verify OTP |
| POST /api/partner/apply | Submit application |
| POST /api/upload-document | KYC document upload |
| POST /api/bank-details | Save bank info |
| POST /api/application-submit | Final submission |
| GET /api/application-status | Check status |
| GET /api/profile | Get user profile |
| PUT /api/profile/update | Update profile |

---

## 📞 Support
Email: help@auratalk.app  
Address: 1203, 22nd Cross Rd, HSR Layout, Bengaluru, Karnataka 560102

---

© 2025 Auratalk | All Rights Reserved
