# Smart Waste Classification ♻️

A Flutter mobile application that uses Artificial Intelligence to classify waste materials and provide recycling guidance.

## 📱 About the Project

Smart Waste helps users identify different types of waste by uploading an image from their gallery. The application uses a trained TensorFlow Lite model to predict the waste category and provides recycling information to encourage responsible waste management.

## ✨ Features

- **User Onboarding:** Enter and save your name for a personalized experience.
- **Waste Classification:** Select an image from your gallery and classify it using an on-device AI model.
- **Six Waste Categories:** Cardboard, Glass, Metal, Paper, Plastic, and Trash.
- **Prediction Confidence:** Display the predicted category and confidence score.
- **Recycling Guide:** Retrieve recycling information related to the detected waste category.
- **Offline Caching:** Save previously retrieved recycling information locally.
- **Persistent Data:** Store user information and app preferences using SharedPreferences.

## 📸 Screenshots

<table>
  <tr>
    <td align="center"><b>Welcome Page</b></td>
    <td align="center"><b>Home Page - Top</b></td>
    <td align="center"><b>Classification Page</b></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/welcome.jpg" width="250"></td>
    <td align="center"><img src="screenshots/home_top.jpg" width="250"></td>
    <td align="center"><img src="screenshots/classification_top.jpg" width="250"></td>
  </tr>
  <tr>
    <td align="center"><b>Recycling Guide</b></td>
    <td align="center"><b>Home - Categories</b></td>
    <td align="center"><b>Classification Result</b></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/recycling_guide.jpg" width="250"></td>
    <td align="center"><img src="screenshots/home_bottom.jpg" width="250"></td>
    <td align="center"><img src="screenshots/classification_result.jpg" width="250"></td>
  </tr>
</table>

## 🛠️ Technologies & Packages

- **Flutter & Dart** – Mobile application development.
- **TensorFlow Lite** – On-device image classification.
- **tflite_core** – Running the trained TensorFlow Lite model.
- **Dio** – API communication.
- **Wikipedia REST API** – Retrieving recycling information.
- **flutter_riverpod** – State management.
- **go_router** – Navigation and route protection.
- **image_picker** – Selecting images from the gallery.
- **shared_preferences** – Local data persistence.
- **image** – Image processing before classification.

## 🧠 AI Model

The application includes a trained TensorFlow Lite image classification model.

It recognizes six categories:

1. Cardboard
2. Glass
3. Metal
4. Paper
5. Plastic
6. Trash

The model runs locally on the device, allowing image classification without requiring an external prediction API.

## 📂 Project Structure

```text
smart_waste_app/
│
├── Model/
│   └── Smart_Waste_Classification.ipynb
│
├── assets/
│   ├── app_icon/
│   │   └── app_icon.png
│   ├── images/
│   │   ├── cardboard.jpg
│   │   ├── Glass.jpg
│   │   ├── Metal.jpg
│   │   ├── Paper.jpg
│   │   ├── Plastic.jpg
│   │   └── Trash.jpg
│   └── models/
│       ├── class_names.json
│       └── waste_model.tflite
│
├── screenshots/
│   ├── welcome.jpg
│   ├── home_top.jpg
│   ├── home_bottom.jpg
│   ├── classification_top.jpg
│   ├── classification_result.jpg
│   └── recycling_guide.jpg
│
├── lib/
│   ├── models/
│   │   └── recycling_guide.dart
│   ├── providers/
│   │   └── recycling_guide_provider.dart
│   ├── routes/
│   │   └── app_router.dart
│   ├── screens/
│   │   ├── welcome_page.dart
│   │   ├── home_page.dart
│   │   ├── classification_page.dart
│   │   └── recycling_guide_page.dart
│   ├── services/
│   │   ├── recycling_guide_service.dart
│   │   └── waste_classifier.dart
│   └── main.dart
│
├── android/
├── ios/
├── test/
│
├── analysis_options.yaml
├── pubspec.yaml
├── pubspec.lock
├── .gitignore
├── .metadata
└── README.md
```

### Main Components

| Component | Responsibility |
|---|---|
| `main.dart` | Application entry point and provider initialization. |
| `models/recycling_guide.dart` | Defines the recycling guide data model. |
| `providers/recycling_guide_provider.dart` | Manages recycling guide state using Riverpod. |
| `routes/app_router.dart` | Handles navigation and route protection using GoRouter. |
| `screens/` | Contains the Welcome, Home, Classification, and Recycling Guide screens. |
| `services/waste_classifier.dart` | Handles image classification using the local TensorFlow Lite model. |
| `services/recycling_guide_service.dart` | Handles API requests for recycling information. |
| `assets/models/` | Stores the trained AI model and its class labels. |
| `assets/images/` | Contains images representing the six waste categories. |
| `assets/app_icon/` | Contains the application icon. |
| `screenshots/` | Contains application screenshots for documentation. |

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code

### Installation

1. Clone the repository:

```bash
git clone https://github.com/JohnGerges20/Smart-Waste-Classification.git
```

2. Navigate to the project directory:

```bash
cd Smart-Waste-Classification
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## 👨‍💻 Author

**John Gerges**

- GitHub: [JohnGerges20](https://github.com/JohnGerges20)
- Email: [johngwanes@gmail.com](mailto:johngwanes@gmail.com)

---

*Building a cleaner and greener future through technology.* 🌱
