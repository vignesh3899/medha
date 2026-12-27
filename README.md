<<<<<<< HEAD
﻿# 🧠 MEDHA

### 🚀 Your On-Device AI Assistant for Android

<p align="center">
  <img src="assets/logo.png" alt="MEDHA Logo" width="180">
</p>

<p align="center">
  <strong>🧠 Local Intelligence. 📱 Android Integration. 🔒 On-Device AI.</strong>
  <br>
  Exploring the possibilities of running AI directly on Android devices.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android">
  <img src="https://img.shields.io/badge/Framework-Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Language-Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/Native-Kotlin-7F52FF?style=for-the-badge&logo=kotlin&logoColor=white" alt="Kotlin">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/AI-Qwen3--1.7B-orange?style=flat-square" alt="Qwen3">
  <img src="https://img.shields.io/badge/Inference-On--Device-blue?style=flat-square" alt="On Device">
  <img src="https://img.shields.io/badge/Status-Work%20in%20Progress-yellow?style=flat-square" alt="Work in Progress">
</p>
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

<p align="center">
&#x20; <img src="[https://skillicons.dev/icons?i=flutter,dart,kotlin,androidstudio,git,github](https://skillicons.dev/icons?i=flutter,dart,kotlin,androidstudio,git,github)" alt="Technology Stack">
</p>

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

<sub>Application screenshots and demonstration videos will be added as development progresses.</sub>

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

<p align="center">   <strong>Developed by Vignesh</strong>   <br>   <a href="[https://github.com/vignesh3899](https://github.com/vignesh3899)">GitHub Profile</a>   <br>   <a href="[https://github.com/vignesh3899/medha](https://github.com/vignesh3899/medha)">MEDHA Repository</a> </p>

---

<p align="center">
&#x20; <h3>🧠 MEDHA</h3>
&#x20; <strong>Exploring the future of local AI on Android.</strong>
&#x20; <br>
&#x20; <em>Built with curiosity. Developing with purpose.</em>
&#x20; <br><br>
&#x20; 🚧 <strong>Currently Under Active Development</strong>
</p>

=======
# 🧠 MEDHA

### Your Personal On-Device AI Assistant for Android

<p align="center">   <img src="assets/logo.png" alt="MEDHA Logo" width="180"> </p>

<p align="center">   <strong>Local Intelligence. Android Integration. Privacy-Focused AI.</strong> </p>

<p align="center">   An experimental Android AI assistant exploring the possibilities of running language models locally on mobile devices. </p>

<p align="center">   <img src="https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android">   <img src="https://img.shields.io/badge/Framework-Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">   <img src="https://img.shields.io/badge/Language-Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">   <img src="https://img.shields.io/badge/Native-Kotlin-7F52FF?style=for-the-badge&logo=kotlin&logoColor=white" alt="Kotlin"> </p>

<p align="center">   <img src="https://img.shields.io/badge/AI-Qwen3--1.7B-orange?style=flat-square" alt="Qwen3">   <img src="https://img.shields.io/badge/Inference-On--Device-blue?style=flat-square" alt="On-device inference">   <img src="https://img.shields.io/badge/Database-SQLite-003B57?style=flat-square&logo=sqlite" alt="SQLite">   <img src="https://img.shields.io/badge/Status-Work%20in%20Progress-yellow?style=flat-square" alt="Work in Progress"> </p>

---

## 📌 About MEDHA

MEDHA is an experimental, privacy-focused Android AI assistant built with Flutter and native Android integration.

The main idea behind MEDHA is simple:

**Bring AI capabilities directly onto an Android device instead of depending entirely on cloud-based AI services.**

The project explores local language-model inference, Android system integration, persistent conversation storage, and offline information retrieval.

MEDHA is currently under active development. Its architecture and features are being improved incrementally, and not every planned feature is complete or production-ready.

## ✨ Features

### 🤖 Local AI Assistant

- Integration architecture for the Qwen3 1.7B language model.
- Local AI inference through a native Android bridge.
- Flutter-to-Kotlin communication using MethodChannel and EventChannel.
- Streaming token responses.
- Designed to work without requiring a cloud AI API.
- No requirement to send ordinary conversations to an external AI server.

### 💬 Conversation Management

- Chat-based assistant interface.
- Persistent conversation storage.
- Conversation history.
- Multiple chat sessions.
- Conversation context management.
- Streaming response display.

### 🧠 Local Memory

- SQLite-based local storage.
- Persistent memory records.
- Memory context supplied to the AI engine.
- Local data management.

### 📅 Android Calendar Integration

- Native Android calendar integration.
- Calendar event creation workflow.
- Birthday and anniversary request handling.
- Permission-based access to calendar functionality.

### 🍳 Offline Recipe Database

MEDHA includes a locally stored recipe dataset containing approximately 7,997 recipes.

Current recipe functionality includes:

- Local compressed recipe database.
- Ingredient-based recipe matching.
- Vegetarian recipe filtering.
- Recipe ranking based on available ingredients.
- Missing ingredient identification.
- Preparation and cooking time information.
- Cooking instructions from the local dataset.

**Planned improvement:** Integrating recipe retrieval directly into the main AI conversation so users can ask cooking questions naturally without navigating to a separate recipe screen.

### 📄 Document Handling

- Native Android file-selection integration.
- Text extraction workflow.
- Document content supplied as context to the assistant.
- PDF processing integration using PDFBox Android.

### ⚙️ Settings and Utilities

- Dedicated settings interface.
- Local application data management.
- Additional utility and task interfaces under development.

---


## 📱 Android System Requirements

MEDHA is designed to run locally on Android devices using an on-device AI model powered by `llama.cpp`.

### Minimum Requirements

| Component | Minimum Requirement |
|---|---|
| Operating System | Android 13 (API 33) |
| CPU Architecture | 64-bit ARM (`arm64-v8a`) or `x86_64` |
| RAM | 4 GB |
| Free Storage | 2 GB |
| Processor | 64-bit processor with ARM NEON support for ARM devices |
| Internet | Not required for local AI inference |
| AI Model | Qwen3 1.7B GGUF (Q4_K_M) |

### Recommended Requirements

| Component | Recommended |
|---|---|
| Operating System | Android 14 or newer |
| CPU Architecture | `arm64-v8a` |
| RAM | 6 GB or more |
| Free Storage | 3 GB or more |
| Processor | Modern multi-core 64-bit processor |
| Thermal Performance | Good sustained CPU performance |
| Storage Type | UFS storage preferred |

### Preferred Requirements

For a smoother experience, especially during on-device AI inference:

- Android 15 or newer.
- 8 GB RAM or more.
- Recent flagship or upper-midrange processor.
- Modern 64-bit ARM architecture.
- 4 GB or more available storage.
- Good thermal management and sustained CPU performance.


### How to Determine Device Compatibility

A device must satisfy all of the following:

1. Run Android 13 (API 33) or newer.
2. Support one of the included architectures: `arm64-v8a` or `x86_64`.
3. Have sufficient available memory to load and run the local AI model.
4. Have sufficient storage for the application and model files.

Devices with less than 6 GB RAM may experience slower inference, memory pressure or application restarts.

### Compatibility Limitations

- Android versions below Android 13 are not supported by the current build.
- 32-bit ARM devices (`armeabi-v7a`) are not supported.
- GPU/NPU acceleration is not guaranteed.
- Actual AI inference performance depends on the processor, available RAM, thermal conditions and model configuration.
- Device compatibility must be verified through real-device testing.

The requirements above are preliminary development targets and may change as MEDHA development and device testing progress.


## 🛠️ Technology Stack

| Technology     | Purpose                           |
| -------------- | --------------------------------- |
| Flutter        | Android application UI            |
| Dart           | Application logic                 |
| Kotlin         | Native Android integration        |
| Qwen3 1.7B     | Local language model              |
| llama.cpp      | Native inference integration      |
| SQLite         | Local persistence                 |
| MethodChannel  | Flutter-to-Android communication  |
| EventChannel   | Streaming AI responses            |
| Gzip / JSON    | Compressed offline recipe dataset |
| PDFBox Android | PDF document processing           |

## 🏗️ Project Architecture

MEDHA uses a hybrid Flutter and native Android architecture.

```text
MEDHA
│
├── Flutter Application
│   │
│   ├── Chat Interface
│   ├── Conversation Management
│   ├── Local Memory
│   ├── Recipe Features
│   ├── Tasks and Utilities
│   └── Settings
│
├── Dart Application Layer
│   │
│   ├── AI Engine Interface
│   ├── Channel Engine
│   ├── Context Management
│   └── Local Database
│
├── Native Android Layer
│   │
│   ├── Kotlin
│   ├── MethodChannel
│   ├── EventChannel
│   ├── Calendar Integration
│   ├── Document Processing
│   └── Native AI Bridge
│
└── Local Resources
    │
    ├── Qwen3 GGUF Model
    ├── SQLite Database
    └── Compressed Recipe Dataset
```

## 🧠 AI Model

MEDHA is designed around local language-model inference.

| Component        | Details               |
| ---------------- | --------------------- |
| Model            | Qwen3                 |
| Model size       | 1.7B parameters       |
| Format           | GGUF                  |
| Quantization     | Q4_K_M                |
| Runtime          | llama.cpp integration |
| Execution        | Android device        |
| AI communication | Native Kotlin bridge  |

The model is intended to run locally on supported Android hardware.

Actual performance depends on device RAM, processor, available memory, model configuration, and native runtime implementation.

**Note:** The Qwen3 model is tracked through Git LFS. Install Git LFS before cloning the repository. If the model file is not downloaded automatically, run `git lfs pull`. The model remains subject to its applicable license.

## 🔐 Privacy Approach

Privacy is an important design consideration for MEDHA.

The project aims to:

- Keep ordinary conversations on the device.
- Store conversation data locally.
- Avoid mandatory cloud AI accounts.
- Avoid requiring external AI API keys for local inference.
- Process supported offline datasets locally.
- Request Android permissions only for features that need them.

Android permissions and local data storage still require appropriate user controls. Local execution alone does not guarantee complete application security.

## 📦 Installation

### Requirements

- Windows, Linux, or macOS development environment.
- Flutter SDK.
- Dart SDK compatible with the project's `pubspec.yaml`.
- Android Studio or Android SDK.
- Android device or emulator.
- Git.

### Clone the Repository

```bash
git clone https://github.com/vignesh3899/medha.git
```

```bash
cd medha
```

### Install Dependencies

```bash
flutter pub get
```

### Check the Development Environment

```bash
flutter doctor -v
```

### Run the Application

```bash
flutter run
```

## 📱 Build APK

To generate a debug APK:

```bash
flutter build apk --debug
```

To generate a release APK:

```bash
flutter build apk --release
```

Generated APK files are located in:

```text
build/app/outputs/flutter-apk/
```

**Important:** A successful APK build does not necessarily mean that local AI inference is configured. Make sure the native AI bridge and required model asset are correctly configured before testing AI functionality.

## 📁 Repository Structure

```text
medha/
│
├── android/
│   └── Native Android implementation
│
├── assets/
│   ├── logo.png
│   └── recipes.json.gz
│
├── lib/
│   ├── main.dart
│   ├── engine.dart
│   ├── channel_engine.dart
│   ├── store.dart
│   ├── glass.dart
│   ├── recipes_page.dart
│   ├── memory_page.dart
│   ├── settings_page.dart
│   ├── tasks_page.dart
│   ├── tools_page.dart
│   └── theme.dart
│
├── pubspec.yaml
├── analysis_options.yaml
└── README.md
```

*The repository structure may change as development progresses.*

## 🚧 Development Status

MEDHA is a work in progress.

The following table describes the current development direction, not a guarantee that every feature is fully tested on every device.

| Feature                           | Status                                  |
| --------------------------------- | --------------------------------------- |
| Flutter Android application       | Implemented                             |
| Chat interface                    | Implemented                             |
| Conversation persistence          | Implemented                             |
| SQLite local storage              | Implemented                             |
| AI engine abstraction             | Implemented                             |
| Native AI bridge                  | Under development / device verification |
| Qwen3 model inference             | Requires device verification            |
| Streaming responses               | Integration implemented                 |
| Local memory context              | Implemented                             |
| Calendar integration              | Implemented; testing ongoing            |
| PDF text extraction               | Integration implemented                 |
| Offline recipe dataset            | Implemented                             |
| Ingredient-based recipe matching  | Implemented                             |
| Recipe-aware AI chat              | Planned                                 |
| Natural-language recipe retrieval | Planned                                 |
| Improved AI reasoning             | Planned                                 |
| Performance optimization          | Ongoing                                 |


## 🤝 Contributions

MEDHA is an independently developed experimental project.

Suggestions, bug reports, and constructive feedback are welcome.

If you find an issue, please include:

- Android device model.
- Android version.
- Steps to reproduce the issue.
- Relevant error logs.
- Expected and actual behavior.

## 🙏 Credits and Acknowledgements

MEDHA is built with assistance from AI development tools and open-source technologies.

| Contributor                        | Contribution                                                                                                |
| ---------------------------------- | ----------------------------------------------------------------------------------------------------------- |
| **Vignesh**                        | Original idea, project direction, feature concepts, design decisions, development coordination and testing. |
| **Claude (Anthropic)**             | Assistance with source-code development and implementation.                                                 |
| **ChatGPT (OpenAI)**               | Technical troubleshooting, debugging assistance, architecture guidance and resolving development issues.    |
| **Qwen Team (Alibaba)**            | Qwen3 language model.                                                                                       |
| **llama.cpp Contributors**         | Open-source local language-model inference technology.                                                      |
| **Recipe Dataset Contributors**    | Recipe data used for the offline recipe functionality.                                                      |
| **Flutter and Dart Communities**   | Frameworks, libraries and development resources.                                                            |
| **Android and Kotlin Communities** | Native Android development tools and documentation.                                                         |

### External Resources

- Flutter: [https://flutter.dev/](https://flutter.dev/)
- Dart: [https://dart.dev/](https://dart.dev/)
- Android Developers: [https://developer.android.com/](https://developer.android.com/)
- Kotlin: [https://kotlinlang.org/](https://kotlinlang.org/)
- llama.cpp: [https://github.com/ggml-org/llama.cpp](https://github.com/ggml-org/llama.cpp)
- Qwen: [https://github.com/QwenLM](https://github.com/QwenLM)
- SQLite: [https://www.sqlite.org/](https://www.sqlite.org/)

All third-party software, models, and datasets remain subject to their respective licenses and attribution requirements.

## 📜 License

The project's license has not yet been finalized.

Until a license is added to the repository, all rights are reserved by the project owner. Third-party components remain subject to their own licenses.

## ⭐ Support the Project

MEDHA is an ongoing experiment in bringing private, local AI capabilities to Android devices.

If you find the project interesting:

- ⭐ Star the repository.
- 🐛 Report bugs.
- 💡 Suggest improvements.
- 🔧 Share constructive feedback.

---

<p align="center">
&#x20; <strong>MEDHA — Local Intelligence, Built for Android.</strong>
</p>

<p align="center">
&#x20; Made with curiosity, experimentation and a passion for technology.
</p>
>>>>>>> v2
