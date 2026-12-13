\# Smart Waste Classification ♻️



A Flutter mobile application that uses Artificial Intelligence to classify waste materials and provide recycling guidance.



\## 📱 About the Project



Smart Waste helps users identify different types of waste by uploading an image from their gallery. The application uses a trained TensorFlow Lite model to predict the waste category and provides recycling information to encourage responsible waste management.



\## ✨ Features



\- \*\*User Onboarding:\*\* Enter and save your name for a personalized experience.

\- \*\*Waste Classification:\*\* Select an image from your gallery and classify it using an on-device AI model.

\- \*\*Six Waste Categories:\*\* Cardboard, Glass, Metal, Paper, Plastic, and Trash.

\- \*\*Prediction Confidence:\*\* Display the predicted category and confidence score.

\- \*\*Recycling Guide:\*\* Retrieve recycling information related to the detected waste category.

\- \*\*Offline Caching:\*\* Save previously retrieved recycling information locally.

\- \*\*Persistent Data:\*\* Store user information and app preferences using SharedPreferences.



\## 🛠️ Technologies \& Packages



\- \*\*Flutter \& Dart\*\* – Mobile application development.

\- \*\*TensorFlow Lite\*\* – On-device image classification.

\- \*\*tflite\_core\*\* – Running the trained TensorFlow Lite model.

\- \*\*Dio\*\* – API communication.

\- \*\*Wikipedia REST API\*\* – Retrieving recycling information.

\- \*\*flutter\_riverpod\*\* – State management.

\- \*\*go\_router\*\* – Navigation and route protection.

\- \*\*image\_picker\*\* – Selecting images from the gallery.

\- \*\*shared\_preferences\*\* – Local data persistence.

\- \*\*image\*\* – Image processing before classification.



\## 🧠 AI Model



The application includes a trained TensorFlow Lite image classification model.



It recognizes six categories:



1\. Cardboard

2\. Glass

3\. Metal

4\. Paper

5\. Plastic

6\. Trash



The model runs locally on the device, allowing image classification without requiring an external prediction API.



\## 📂 Project Structure



```text

smart\_waste\_app/

│

├── assets/

│   ├── app\_icon/

│   │   └── app\_icon.png

│   ├── images/

│   │   ├── cardboard.jpg

│   │   ├── Glass.jpg

│   │   ├── Metal.jpg

│   │   ├── Paper.jpg

│   │   ├── Plastic.jpg

│   │   └── Trash.jpg

│   └── models/

│       ├── class\_names.json

│       └── waste\_model.tflite

│

├── lib/

│   ├── models/

│   │   └── recycling\_guide.dart

│   │

│   ├── providers/

│   │   └── recycling\_guide\_provider.dart

│   │

│   ├── routes/

│   │   └── app\_router.dart

│   │

│   ├── screens/

│   │   ├── welcome\_page.dart

│   │   ├── home\_page.dart

│   │   ├── classification\_page.dart

│   │   └── recycling\_guide\_page.dart

│   │

│   ├── services/

│   │   ├── recycling\_guide\_service.dart

│   │   └── waste\_classifier.dart

│   │

│   └── main.dart

│

├── android/                  # Android platform files

├── ios/                      # iOS platform files

├── test/                     # Application tests

│

├── analysis\_options.yaml     # Dart and Flutter lint rules

├── pubspec.yaml              # Project configuration and dependencies

├── pubspec.lock              # Locked dependency versions

├── .gitignore                # Git ignored files

├── .metadata                 # Flutter project metadata

└── README.md                 # Project documentation

```



\### Main Components



| Component | Responsibility |

|---|---|

| `main.dart` | Application entry point and provider initialization. |

| `models/recycling\_guide.dart` | Defines the recycling guide data model. |

| `providers/recycling\_guide\_provider.dart` | Manages recycling guide state using Riverpod. |

| `routes/app\_router.dart` | Handles navigation and route protection using GoRouter. |

| `screens/` | Contains the Welcome, Home, Classification, and Recycling Guide screens. |

| `services/waste\_classifier.dart` | Handles image classification using the local TensorFlow Lite model. |

| `services/recycling\_guide\_service.dart` | Handles API requests for recycling information. |

| `assets/models/` | Stores the trained AI model and its class labels. |

| `assets/images/` | Contains images representing the six waste categories. |

| `assets/app\_icon/` | Contains the application icon. |



\## 🚀 Getting Started



\### Prerequisites



\- Flutter SDK

\- Dart SDK

\- Android Studio or Visual Studio Code



\### Installation



1\. Clone the repository:



```bash

git clone https://github.com/JohnGerges20/Smart-Waste-Classification.git

```



2\. Navigate to the project directory:



```bash

cd Smart-Waste-Classification

```



3\. Install dependencies:



```bash

flutter pub get

```



4\. Run the application:



```bash

flutter run

```



\## 👨‍💻 Developer



\*\*John Gerges\*\*



GitHub: \[JohnGerges20](https://github.com/JohnGerges20)



\---



\*Building a cleaner and greener future through technology.\* 🌱

