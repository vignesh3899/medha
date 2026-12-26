# 🧠 MEDHA

### 🚀 Your On-Device AI Assistant for Android

\<p align="center">
&#x20; \<img src="assets/logo.png" alt="MEDHA Logo" width="180">
\</p>

\<p align="center">
&#x20; \<strong>🧠 Local Intelligence. 📱 Android Integration. 🔒 On-Device AI.\</strong>
&#x20; \<br>
&#x20; Exploring the possibilities of running AI directly on Android devices.
\</p>

\<p align="center">
&#x20; \<img src="[https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge&logo=android&logoColor=white](https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge\&logo=android\&logoColor=white)" alt="Android">
&#x20; \<img src="[https://img.shields.io/badge/Framework-Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white](https://img.shields.io/badge/Framework-Flutter-02569B?style=for-the-badge\&logo=flutter\&logoColor=white)" alt="Flutter">
&#x20; \<img src="[https://img.shields.io/badge/Language-Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white](https://img.shields.io/badge/Language-Dart-0175C2?style=for-the-badge\&logo=dart\&logoColor=white)" alt="Dart">
&#x20; \<img src="[https://img.shields.io/badge/Native-Kotlin-7F52FF?style=for-the-badge&logo=kotlin&logoColor=white](https://img.shields.io/badge/Native-Kotlin-7F52FF?style=for-the-badge\&logo=kotlin\&logoColor=white)" alt="Kotlin">
\</p>

\<p align="center">
&#x20; \<img src="[https://img.shields.io/badge/AI-Qwen3--1.7B-orange?style=flat-square](https://img.shields.io/badge/AI-Qwen3--1.7B-orange?style=flat-square)" alt="Qwen3">
&#x20; \<img src="[https://img.shields.io/badge/Inference-On--Device-blue?style=flat-square](https://img.shields.io/badge/Inference-On--Device-blue?style=flat-square)" alt="On Device">
&#x20; \<img src="[https://img.shields.io/badge/Status-Work%20in%20Progress-yellow?style=flat-square](https://img.shields.io/badge/Status-Work%20in%20Progress-yellow?style=flat-square)" alt="Work in Progress">
\</p>

---

> [!WARNING]
> 🚧 **WORK IN PROGRESS — UNDER ACTIVE DEVELOPMENT**
>
> MEDHA is an experimental project and is **not yet ready for general use or production deployment**. Development is ongoing. Features, architecture, interface and functionality are subject to change. Some components may be incomplete or unstable.

---

## 📑 Table of Contents

- [🌟 Overview](#-overview)
- [💡 Why MEDHA?](#-why-medha)
- [🎯 Project Vision](#-project-vision)
- [✨ Features](#-features)
- [⚙️ How It Works](#️-how-it-works)
- [🏗️ System Architecture](#️-system-architecture)
- [🛠️ Technology Stack](#️-technology-stack)
- [🤖 AI Model](#-ai-model)
- [📱 Native Android Integration](#-native-android-integration)
- [📂 Project Structure](#-project-structure)
- [🚀 Getting Started](#-getting-started)
- [📸 Screenshots & Showcase](#-screenshots--showcase)
- [📊 Development Progress](#-development-progress)
- [🗺️ Roadmap](#️-roadmap)
- [⚠️ Current Limitations](#️-current-limitations)
- [🤝 Contributing](#-contributing)
- [📜 Disclaimer](#-disclaimer)
- [👨‍💻 Developer](#-developer)

---

## 🌟 Overview

**MEDHA** is an experimental Android AI assistant built around the idea of bringing artificial intelligence directly onto mobile devices.

The project explores how a compact language model can run locally on Android and interact with native Android functionality through a dedicated application interface.

Instead of relying entirely on remote AI inference services, MEDHA is being developed with an integrated **Qwen3-1.7B language model** for on-device inference.

### 🔍 What makes MEDHA interesting?

- 🧠 **Local AI:** Language model inference directly on the Android device.
- 📱 **Native Integration:** Communication with Android functionality using Kotlin.
- 🔌 **Flutter + Kotlin:** A combination of modern UI development and native Android capabilities.
- 💾 **Bundled Model:** The model is intended to be included with the application rather than requiring a separate model download.
- 🛠️ **Productivity Focus:** An evolving collection of tools and everyday application features.

> 💭 The long-term goal is to explore a more capable Android assistant that combines local AI with practical device-level functionality.

---

## 💡 Why MEDHA?

Many AI applications depend on remote servers, internet connectivity and external inference APIs.

MEDHA explores an alternative approach: **bringing the AI engine closer to the user by running it directly on the device.**

| Conventional Cloud AI       | MEDHA's Development Approach                |
| --------------------------- | ------------------------------------------- |
| Remote model inference      | Local model inference                       |
| Often requires internet     | Designed for offline model inference        |
| External inference services | Integrated native inference library         |
| Server-dependent processing | On-device processing for supported features |

*This is an architectural comparison, not a claim that every MEDHA feature currently works offline.*

---

## 🎯 Project Vision

MEDHA is being developed with the following objectives:

| 🎯 Objective              | 📝 Description                                             |
| ------------------------- | ---------------------------------------------------------- |
| 🧠 On-Device Intelligence | Run a language model locally on Android.                   |
| 🔒 Local Processing       | Reduce dependence on external AI inference services.       |
| 📱 Android Integration    | Connect AI interactions with native Android functionality. |
| ⚡ Performance             | Explore efficient inference on mobile hardware.            |
| 🛠️ Productivity          | Build useful tools around the AI assistant.                |
| 🎨 User Experience        | Develop a clean, consistent and intuitive interface.       |

---

## ✨ Features

The following sections describe implemented foundations and the intended direction of development. Individual capabilities may still be incomplete.

### 🧠 1. AI Chat

A conversational interface powered by the locally integrated Qwen3 model.

Current development includes:

- 💬 AI conversation interface.
- 🤖 Local model integration.
- ⚡ Response generation through the native inference layer.
- 🧩 Streaming response handling.
- 🧹 Improved response presentation.
- 🧠 Ongoing work on reasoning and response quality.

### 🤖 2. On-Device AI Engine

MEDHA integrates a quantized Qwen3 language model into the Android application.

Key components:

- GGUF model format.
- Q4_K_M quantization.
- Native inference library.
- Android model asset integration.
- Local model execution.

### 📅 3. Calendar Integration

MEDHA includes native Android calendar functionality implemented using Kotlin.

Development includes:

- 📆 Calendar event creation.
- 🔗 Flutter-to-Kotlin communication.
- 🔐 Android calendar permission handling.
- 📱 Integration with Android's Calendar Provider.

Calendar event creation has been tested during development. Further compatibility and reliability testing remains necessary.

### 📝 4. Tasks & Productivity

MEDHA includes dedicated application sections for productivity-related functionality.

Current application areas:

- 📝 Tasks.
- 🧰 Tools.
- ⚙️ Settings.

These sections are being developed and refined.

### 📱 5. Native Android Integration

The application combines Flutter's interface with native Android functionality.

This allows MEDHA to explore capabilities beyond a conventional chat interface.

---

## ⚙️ How It Works

MEDHA combines Flutter, Dart, Kotlin and a locally integrated language model.

### 🔄 Basic Processing Flow

1. 👤 User enters a message.
2. 📱 Flutter receives the input.
3. 🧠 The local AI engine processes the request.
4. ⚙️ The native inference library executes the model.
5. 🤖 Qwen3 generates a response.
6. 💬 The result is returned to the Flutter interface.
7. 📲 Supported Android operations are handled through separate native application logic.

An AI response does not itself confirm that an Android operation succeeded. Application-level execution and result validation are required.

---

## 🏗️ System Architecture

The current architecture separates the user interface, AI inference and native Android functionality.

```mermaid
flowchart TD
    A["👤 User"] --> B["📱 Flutter Application"]
    B --> C["💬 Chat Interface"]
    B --> D["⚙️ Application Logic"]
    C --> E["🧠 Local AI Engine"]
    E --> F["🔌 Native Inference Library"]
    F --> G["🤖 Qwen3 GGUF Model"]
    D --> H["🔗 Flutter MethodChannel"]
    H --> I["📱 Kotlin Android Layer"]
    I --> J["⚙️ Android System APIs"]
    J --> K["📅 Calendar & Supported Tools"]
    E --> C
    K --> B
```

### 🧩 Architecture Components

| Component          | Responsibility                       |
| ------------------ | ------------------------------------ |
| 📱 Flutter         | Application interface and navigation |
| 💻 Dart            | Application logic                    |
| 🧠 Local AI Engine | Communication with local inference   |
| 🔌 Native AAR      | Native inference library integration |
| 🤖 Qwen3           | Language model                       |
| 🔗 MethodChannel   | Flutter–Kotlin communication         |
| ⚙️ Kotlin          | Native Android functionality         |
| 📲 Android APIs    | Supported device-level operations    |

---

## 🛠️ Technology Stack

\<p align="center">
&#x20; \<img src="[https://skillicons.dev/icons?i=flutter,dart,kotlin,androidstudio,git,github](https://skillicons.dev/icons?i=flutter,dart,kotlin,androidstudio,git,github)" alt="Technology Stack">
\</p>

| Technology  | Purpose                       |
| ----------- | ----------------------------- |
| Flutter     | Android application UI        |
| Dart        | Application development       |
| Kotlin      | Native Android integration    |
| Qwen3-1.7B  | Local language model          |
| GGUF        | Model file format             |
| Q4_K_M      | Model quantization            |
| Native AAR  | Inference library integration |
| Android SDK | Android development           |
| Gradle      | Android build system          |

---

## 🤖 AI Model

MEDHA currently integrates **Qwen3-1.7B**, configured for local inference.

### 📊 Model Configuration

| Property              | Details                  |
| --------------------- | ------------------------ |
| Model                 | Qwen3-1.7B               |
| Format                | GGUF                     |
| Quantization          | Q4_K_M                   |
| Approximate file size | 1.28 GB                  |
| Execution target      | Android                  |
| Inference             | On-device                |
| Integration           | Native inference library |

### 💡 Why Q4_K_M?

Mobile devices have limited memory, storage and processing resources compared with desktop systems.

Quantization reduces model storage and memory requirements compared with higher-precision representations.

Q4_K_M is being used as a practical configuration for experimenting with local language model inference on Android.

Actual performance depends on device hardware, available memory, inference settings and other running applications.

---

## 📱 Native Android Integration

One of MEDHA's important technical components is communication between Flutter and native Android code.

### 🔗 Flutter MethodChannel

The application uses Flutter's MethodChannel mechanism to communicate with Kotlin.

Current native integration includes:

- 📅 Calendar-related operations.
- 🔐 Android permission handling.
- ⚙️ Native application functionality.

Native implementation:

```text
android/app/src/main/kotlin/com/example/nexus_ai/
```

The package namespace is currently `com.example.nexus_ai` and may change during development.

---

## 📂 Project Structure

The repository is organized around the Flutter application and Android-specific implementation.

```text
MEDHA/
│
├── android/
│   └── app/
│       ├── libs/
│       │   └── lib-release.aar
│       │
│       └── src/
│           └── main/
│               ├── assets/
│               │   └── models/
│               │       └── Qwen3-1.7B-Q4_K_M.gguf
│               │
│               ├── kotlin/
│               │   └── com/example/nexus_ai/
│               │       ├── MainActivity.kt
│               │       └── Tools.kt
│               │
│               └── AndroidManifest.xml
│
├── assets/
│   └── logo.png
│
├── lib/
│   ├── main.dart
│   ├── channel_engine.dart
│   ├── store.dart
│   ├── settings_page.dart
│   ├── tasks_page.dart
│   ├── theme.dart
│   └── tools_page.dart
│
├── HOW_TO_RUN.txt
├── pubspec.yaml
└── README.md
```

*The repository structure may change as development continues.*

---

## 🚀 Getting Started

These instructions are intended for developers who want to explore the project and run a development build.

### 📋 Prerequisites

- Flutter SDK.
- Dart SDK.
- Android SDK.
- Java Development Kit 17.
- Android Studio or Visual Studio Code.
- Compatible Android device or emulator.

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/vignesh3899/medha.git
```

### 2️⃣ Open the Project

```bash
cd medha
```

### 3️⃣ Install Dependencies

```bash
flutter pub get
```

### 4️⃣ Verify Your Environment

```bash
flutter doctor
```

Resolve any required Android toolchain issues.

### 5️⃣ Connect Your Android Device

Enable USB debugging or start a compatible Android emulator.

Check connected devices:

```bash
flutter devices
```

### 6️⃣ Run MEDHA

```bash
flutter run
```

> [!NOTE]
> These instructions are for development builds. Successful execution depends on the model asset, native inference library, Android SDK configuration and device compatibility.
>
> For additional instructions, see [`HOW_TO_RUN.txt`](HOW_TO_RUN.txt).

---

## 📸 Screenshots & Showcase

\<sub>Application screenshots and demonstration videos will be added as development progresses.\</sub>

| Application             | Preview     |
| ----------------------- | ----------- |
| 🏠 Home / Chat          | Coming Soon |
| 🤖 AI Interaction       | Coming Soon |
| 📅 Calendar Integration | Coming Soon |
| 📝 Tasks                | Coming Soon |
| 🧰 Tools                | Coming Soon |
| ⚙️ Settings             | Coming Soon |

---

## 📊 Development Progress

MEDHA is currently under active development.

### ✅ Implemented Foundations

- [x] Flutter application foundation.
- [x] Local Qwen3 model integration.
- [x] Native Android inference library integration.
- [x] Flutter-to-Kotlin communication.
- [x] AI chat interface.
- [x] Calendar event integration.
- [x] Initial Tasks, Tools and Settings sections.

### 🚧 Ongoing Development

- [ ] Improve AI response quality and reasoning.
- [ ] Expand native Android integrations.
- [ ] Improve AI tool execution and result validation.
- [ ] Refine conversation management.
- [ ] Improve UI/UX.
- [ ] Optimize model inference and memory consumption.
- [ ] Test across different Android devices.
- [ ] Improve application reliability.
- [ ] Prepare a stable Android release.

---

## 🗺️ Roadmap

| Area             | Planned Development                           |
| ---------------- | --------------------------------------------- |
| 🧠 AI Engine     | Better local inference and response handling  |
| 📱 Android Tools | Additional native Android integrations        |
| 📝 Productivity  | More useful everyday tools                    |
| 💾 Memory        | Explore structured local conversation context |
| ⚡ Performance    | Optimize inference speed and memory usage     |
| 🎨 Interface     | Improve application design and navigation     |
| 🧪 Testing       | Broader device compatibility testing          |
| 📦 Release       | Prepare a stable Android application          |

*Roadmap items are planned development goals and are not guaranteed features.*

---

## ⚠️ Current Limitations

As an experimental project, MEDHA currently has limitations:

- 🚧 The application is not production-ready.
- 💾 The bundled model requires significant storage.
- 📱 Performance varies depending on Android hardware.
- 🧠 Inference speed and memory usage require further optimization.
- 🧩 Some application sections remain under development.
- 🔐 Native operations may require permissions and compatible system configurations.
- 🧪 Broad device compatibility testing is still required.

---

## 🤝 Contributing

MEDHA is currently maintained as an independent development project.

The source code is available for exploration. However, the architecture and implementation are still evolving.

Please keep in mind:

- Existing functionality may change.
- Internal APIs are not yet stable.
- Documentation may change as development progresses.
- Experimental features may not work consistently.

---

## 📜 Disclaimer

MEDHA is an independent experimental software project developed for learning, research and Android application development.

- It is not an officially released application.
- It is not ready for production deployment.
- It is not affiliated with or endorsed by the developers of Qwen or other third-party technologies.
- Third-party models, libraries and dependencies remain subject to their respective licenses and terms.

No license has been specified for this repository yet. Do not assume unrestricted reuse or redistribution rights.

---

## 👨‍💻 Developer

\<p align="center">   \<strong>Developed by Vignesh\</strong>   \<br>   \<a href="[https://github.com/vignesh3899](https://github.com/vignesh3899)">GitHub Profile\</a>   \<br>   \<a href="[https://github.com/vignesh3899/medha](https://github.com/vignesh3899/medha)">MEDHA Repository\</a> \</p>

---

\<p align="center">
&#x20; \<h3>🧠 MEDHA\</h3>
&#x20; \<strong>Exploring the future of local AI on Android.\</strong>
&#x20; \<br>
&#x20; \<em>Built with curiosity. Developing with purpose.\</em>
&#x20; \<br>\<br>
&#x20; 🚧 \<strong>Currently Under Active Development\</strong>
\</p>
