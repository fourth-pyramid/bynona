# Baynona - E-commerce Application

Baynona is a modern, feature-rich e-commerce mobile application built with Flutter. It provides a seamless shopping experience for both wholesale and retail customers, featuring a robust architecture and a polished user interface.

## 🚀 Key Features

- **User Authentication**: Secure Login, Registration, and OTP verification.
- **Product Discovery**:
  - Home screen with dynamic banners and sliders.
  - Comprehensive category browsing.
  - Multi-level category item viewing.
  - Advanced search for products and orders.
- **Shopping Experience**:
  - Detailed product views with reviews and ratings.
  - Integrated shopping cart management.
  - Wishlist/Favorites for personalized shopping.
  - Wholesale and Retail purchase modes.
- **Order Management**:
  - Simplified checkout process.
  - Cash on Delivery (COD) payment integration.
  - Real-time shipping fee calculation.
  - Detailed order history and tracking.
- **App Management**:
  - Global theme switching (Light/Dark mode).
  - Multi-language support (Arabic/English).
  - Real-time internet connection monitoring and handling.
  - Onboarding experience for new users.

## 🛠️ Technical Stack

- **Framework**: [Flutter](https://flutter.dev/)
- **State Management**: [flutter_bloc](https://pub.dev/packages/flutter_bloc) (Cubit)
- **Dependency Injection**: [get_it](https://pub.dev/packages/get_it)
- **Networking**: [dio](https://pub.dev/packages/dio)
- **Local Storage**: [shared_preferences](https://pub.dev/packages/shared_preferences)
- **UI & Animations**:
  - `carousel_slider`, `smooth_page_indicator`
  - `skeletonizer` for loading states
  - `flutter_screenutil` for responsive design
  - `cached_network_image` for optimized image loading
- **Connectivity**: `connectivity_plus`, `internet_state_manager`
- **Localization**: `flutter_localizations`, `intl`

## 📂 Project Structure

The project follows a feature-based architecture:

- `lib/core`: Contains common utilities, service locator, networking, and base theme/localization config.
- `lib/features`: Contains all self-contained modules:
  - `auth`, `cart`, `categories`, `home`, `orders`, `product`, `profile`, `search`, etc.
- `lib/l10n`: Localization files.
- `assets/`: Images, icons, and onboarding resources.

## 🏁 Getting Started

### Prerequisites

- Flutter SDK (version 3.10.0 or higher)
- Android Studio / VS Code with Flutter extensions
- An Android/iOS emulator or physical device

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   ```
2. Navigate to the project directory:
   ```bash
   cd baynona
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the application:
   ```bash
   flutter run
   ```

