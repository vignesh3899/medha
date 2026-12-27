# 🧠 MEDHA

### Your Personal On-Device AI Assistant for Android

<p align="center">   <img src="assets/logo.png" alt="MEDHA Logo" width="180"> </p>

<p align="center">   <strong> 🧠 Local Intelligence. 📱 Android Integration. 🔒 Privacy-Focused AI.</strong> </p>

<p align="center">   An experimental Android AI assistant exploring the possibilities of running language models locally on mobile devices. </p>

<p align="center">   <img src="https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android">   <img src="https://img.shields.io/badge/Framework-Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">   <img src="https://img.shields.io/badge/Language-Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">   <img src="https://img.shields.io/badge/Native-Kotlin-7F52FF?style=for-the-badge&logo=kotlin&logoColor=white" alt="Kotlin"> </p>

<p align="center">   <img src="https://img.shields.io/badge/AI-Qwen3--1.7B-orange?style=flat-square" alt="Qwen3">   <img src="https://img.shields.io/badge/Inference-On--Device-blue?style=flat-square" alt="On-device inference">   <img src="https://img.shields.io/badge/Database-SQLite-003B57?style=flat-square&logo=sqlite" alt="SQLite">   <img src="https://img.shields.io/badge/Status-Work%20in%20Progress-yellow?style=flat-square" alt="Work in Progress"> </p>

---

<p align="center">
  <img src="docs/images/banner.png" alt="MEDHA - Private Offline AI Assistant" width="100%">
</p>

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

## 🏗️ System Architecture

MEDHA follows a modular architecture that separates the Flutter user interface, application logic, local AI inference, and native Android functionality.

```mermaid
flowchart TD
    A["👤 User"] --> B["📱 MEDHA Flutter Application"]

    B --> C["💬 Chat Interface"]
    B --> D["🧩 Application Modules"]

    D --> E["📋 Tasks"]
    D --> F["🍳 Recipes"]
    D --> G["🛠️ Tools"]
    D --> H["⚙️ Settings"]

    C --> I["🧠 Local AI Engine"]
    I --> J["🔌 Native Inference Bridge"]
    J --> K["🤖 Qwen3 1.7B GGUF Model"]

    C --> L["🔗 Flutter MethodChannel"]
    D --> L
    L --> M["📱 Kotlin Android Layer"]
    M --> N["⚙️ Android System APIs"]
    N --> O["📅 Calendar & Supported Device Features"]

    K --> I
    I --> C
    O --> B
```
--- 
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

**Note:** The model file is not included in this repository unless explicitly provided in a release. Users must obtain the model separately and comply with its applicable license.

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
