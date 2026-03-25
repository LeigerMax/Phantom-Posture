# Phantom Posture 

**Phantom Posture** is an elegant Flutter application designed to help you correct and maintain a healthy posture on a daily basis through an intelligent and unintrusive notification system.

## 🌟 Key Features

*   **Smart Posture Reminders**: A background local notification system that gently reminds you to sit up straight throughout the day.
*   **Quick Actions**: Validate your posture corrections directly from notifications without even having to open the app (e.g., *"I corrected my posture"*).
*   **Customizable Rhythm**: Set your own notification frequency and schedule through a dedicated onboarding flow, perfectly adapting to your daily routine.
*   **Multilingual Support**: The application is fully available in English and French, with dynamic switching on the fly.
*   **Dynamic Theme**: Full support for Light and Dark modes (Material 3), automatically adapting to your system preferences.
*   **Security & Privacy**: Your data and progression settings are securely stored locally using `flutter_secure_storage`.

## 🚀 Getting Started

### Prerequisites

Make sure you have the following installed on your machine:
*   [Flutter SDK](https://flutter.dev/docs/get-started/install) (`^3.9.0` or newer)
*   Dart SDK
*   Android Studio / Xcode for emulation

### Installation

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/LeigerMax/Phantom-Posture.git
    ```

2.  **Navigate to the app directory**:
    ```bash
    cd Phantom-Posture/phantom_posture_app
    ```

3.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

4.  **Run the application**:
    ```bash
    flutter run
    ```

## 🛠️ Tech Stack & Architecture

*   **Framework**: [Flutter](https://flutter.dev/) & Dart
*   **State Management**: `provider`
*   **Local Storage**: `shared_preferences` & `flutter_secure_storage`
*   **Notifications**: `flutter_local_notifications`
*   **Time Management**: `timezone`
*   **Architecture Pattern**: "Feature-first" structure for clean and modular responsibility separation (Dashboard, Onboarding, Settings).

## 👨‍💻 Author

Developed and maintained by **[LeigerMax](https://github.com/LeigerMax)**.

---
*If this project helps you maintain a better posture, feel free to give it a ⭐️ on GitHub!*
