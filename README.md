
# 🛡️ SURAKSHA
### AI/ML-Based Women Safety and Risk-Aware Night Travel Assistance System

SURAKSHA is a women safety mobile application designed to support safer travel through emergency assistance, journey monitoring, trusted contacts, and intelligent route-risk assessment.

The project aims to combine mobile technology, location services, machine learning, and emergency communication to help users make more informed travel decisions.

---

## 🎯 Project Objectives

- Provide quick access to emergency assistance through an SOS interface.
- Allow users to manage trusted emergency contacts.
- Support destination-based journey planning.
- Enable live location tracking during journeys.
- Explore machine learning-based route-risk prediction.
- Provide safer route recommendations based on risk assessment.
- Support emergency escalation when unusual journey activity is detected.

---

## ✨ Key Features

### Currently Implemented

- Flutter-based Android application.
- Dark navy and teal user interface.
- Splash screen and login screen.
- User registration using Firebase Authentication.
- Email verification.
- Password reset functionality.
- Home screen with destination entry interface.
- Profile screen and authentication workflow.

### Planned Features

- OpenStreetMap integration.
- Current GPS location detection.
- Interactive navigation map.
- Route generation and alternative routes.
- Machine learning-based risk prediction.
- SHAP-based model explainability.
- Trusted contacts management.
- Live journey tracking.
- SOS emergency notifications.
- Route deviation and inactivity detection.

> Note: Planned features are under development and should not be considered fully operational.

---

## 🛠️ Technology Stack

| Component | Technology |
|---|---|
| Mobile Application | Flutter |
| Programming Language | Dart |
| Authentication | Firebase Authentication |
| Backend | Python, FastAPI (planned) |
| Database | PostgreSQL + PostGIS (planned) |
| Machine Learning | Scikit-learn, XGBoost (planned) |
| Explainable AI | SHAP (planned) |
| Maps | OpenStreetMap (planned) |
| Notifications | Firebase Cloud Messaging (planned) |
| Version Control | Git and GitHub |

---

## 📱 Application Screens

The application currently includes:

- Splash Screen
- Login Screen
- Registration Screen
- Home Screen
- Trusted Contacts interface
- Profile Screen

---

## 🏗️ Project Structure

```text
suraksha_app/
│
├── android/
├── assets/
│   └── icon/
│
├── lib/
│   ├── main.dart
│   ├── firebase_options.dart
│   │
│   ├── screens/
│   │   ├── splash_screen.dart
│   │   ├── login_screen.dart
│   │   ├── registration_screen.dart
│   │   └── home_screen.dart
│   │
│   └── theme/
│       └── app_theme.dart
│
├── test/
├── pubspec.yaml
├── pubspec.lock
├── README.md
└── .gitignore
```

---

## ⚙️ Installation and Setup

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Android SDK
- Firebase project

### 1. Clone the Repository

```bash
git clone https://github.com/RonakMaini/SURAKSHA.git
```

### 2. Navigate to the Project

```bash
cd SURAKSHA
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Firebase Configuration

Configure your own Firebase project for Android.

You will need:

- `google-services.json` inside `android/app/`
- A valid `lib/firebase_options.dart`
- Firebase Authentication with Email/Password enabled.

Do not upload private service-account credentials or secrets.

### 5. Run the Application

```bash
flutter run
```

---

## 📦 Generate Android APK

To generate a release APK:

```bash
flutter build apk --release
```

The generated APK will be available at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

## 👥 Project Team

**Institution:** Graphic Era (Deemed to be University), Dehradun  
**Department:** Computer Science and Engineering  
**Project:** SURAKSHA  
**Team ID:** MP2026CSE129  
**Project Supervisor:** Mr. Chitransh Bose

| Team Member | Roll Number | Responsibility |
|---|---|---|
| Ronak Maini | 2023574 | ML Risk Prediction & Explainability |
| Raghav Khandelwal | 2023546 | Backend & Database Design |
| Sanyam Garg | 2024326 | Mobile App & Frontend |
| Parinita Teli | 2023503 | Safety Features & Emergency Workflow |

---

## 🔮 Future Scope

- Advanced AI-powered route-risk prediction.
- Real-time safety monitoring.
- Integration with emergency services.
- Improved location intelligence.
- Automated emergency escalation.
- Wider platform support.

---

## 🔗 Repository

GitHub: https://github.com/RonakMaini/SURAKSHA

---

## 📄 Disclaimer

SURAKSHA is an academic major project currently under development. Its planned safety and emergency features are not a substitute for official emergency services. Do not rely on the application as the sole means of personal safety.

---

**Built with the goal of making journeys safer.**

🛡️ SURAKSHA – Your Safety, Our Priority.
