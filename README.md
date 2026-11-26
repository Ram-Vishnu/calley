# Calley – Automatic Call Dialer Flutter Application

Calley is a production-quality, professional Flutter mobile application designed for automatic call dialing, list management, and real-time dashboard analytics. Built with clean feature-first architecture, robust state management using **Riverpod**, type-safe routing with **GoRouter**, and customized Material 3 themes.

---

## 🚀 Key Features

1. **Choose Language (Screen 01)**: Supports 9 languages with native scripts (English, Hindi, Bengali, Kannada, Punjabi, Tamil, Telugu, French, Spanish).
2. **User Registration (Screen 02)**: Complete registration flow with name, email, password show/hide, country code phone picker, terms validation, and API integration.
3. **WhatsApp OTP Verification (Screen 03)**: 6-digit `pinput` fields with auto-advance, error animation, resend timer, and verification API.
4. **User Login (Screen 04)**: Email/Password sign-in, secure token storage, and authentication guard routing.
5. **Home / Welcome Screen (Screen 05)**: User profile banner, web panel upload info card, 2-Minute Challenge video card, and direct WhatsApp support action.
6. **Dashboard Analytics (Screens 06 & 08)**:
   - **Empty State**: Guidance card for uploading lists on app.getcalley.com.
   - **List Selected State**: Interactive `fl_chart` Donut Chart with animated segments (Pending, Done, Scheduled), interactive stat tiles with touch feedback, and list picker.
7. **Calling Lists Bottom Sheet (Screen 07)**: Bottom sheet with refresh button (animated rotation), shimmer skeleton loading, and instant list selection.
8. **Settings Screen (Screen 07)**: Profile card, app language selector, password reset placeholder, and dynamic Theme switcher (Light / Dark / System).
9. **Side Navigation Drawer (Screen 09)**: User profile header, app version (`package_info_plus`), share app (`share_plus`), navigation shortcuts, and secure logout.

---

## 🛠 Tech Stack

- **Flutter SDK**: 3.2+
- **State Management**: Riverpod (`flutter_riverpod`)
- **Navigation**: `go_router` with Auth Guards
- **Networking**: `dio` + custom `AuthInterceptor`, `PrettyDioLogger`, and `ApiException` mapping
- **Local Storage**: `flutter_secure_storage` (auth token, user ID) & `shared_preferences` (locale, theme mode, selected list)
- **Localization**: `flutter_localizations` + ARB files (`app_en.arb`, `app_hi.arb`, `app_bn.arb`, `app_kn.arb`, `app_pa.arb`, `app_ta.arb`, `app_te.arb`, `app_fr.arb`, `app_es.arb`)
- **UI & Animations**: `fl_chart`, `pinput`, `google_fonts` (Inter), `flutter_animate`, `shimmer`, `country_code_picker`, `url_launcher`, `share_plus`, `package_info_plus`

---

## 🏗 Architecture & Folder Structure

```
lib/
  main.dart
  app.dart
  l10n/                     // ARB translation files for 9 languages
  core/
    constants/              // api_constants.dart, storage_keys.dart
    theme/                  // app_colors.dart (ThemeExtension), app_theme.dart, app_text_styles.dart
    network/                // dio_client.dart, api_exception.dart
    router/                 // app_router.dart
    storage/                // secure_storage.dart, prefs.dart
    utils/                  // result.dart, validators.dart
    widgets/                // reusable UI components (AppButton, AppTextField, PhoneField, StatTile, AppDrawer, AppBottomNav, etc.)
  features/
    language/               // Language selection screen & locale state notifier
    auth/                   // Register, WhatsApp OTP, Login screens & Auth state provider
    home/                   // Home / Welcome screen
    lists/                  // Lists repository & Calling Lists bottom sheet
    dashboard/              // Dashboard screen with donut chart and stats
    settings/               // Settings screen & Theme mode state notifier
```

---

## 📡 REST API Integration

**Base URL**: `https://mock-api.calleyacd.com/api`

| Feature | Method | Endpoint | Description |
|---|---|---|---|
| Register | POST | `/auth/register` | Register user with username, email, and password |
| Send OTP | POST | `/auth/send-otp` | Send email OTP |
| Verify OTP | POST | `/auth/verify-otp` | Verify 6-digit OTP code |
| Login | POST | `/auth/login` | Sign in with email and password |
| Get Lists | GET | `/list?userId=<userId>` | Fetch list of calling lists |
| Get List Details | GET | `/list/<listId>` | Fetch statistics for specific calling list |

---

## 🏃 Setup & Running

1. **Get Dependencies**:
   ```bash
   flutter pub get
   ```

2. **Generate Localization Code**:
   ```bash
   flutter gen-l10n
   ```

3. **Run Static Analysis & Tests**:
   ```bash
   flutter test
   ```

4. **Launch Application**:
   ```bash
   flutter run
   ```
