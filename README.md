# Bloom 🌸

> A cross-platform quick-commerce marketplace app for discovering and ordering local flower bouquets and curated gifts — built with **Flutter** and **Dart**.

![Status](https://img.shields.io/badge/Status-Work%20in%20Progress-yellow?style=flat-square)
![Framework](https://img.shields.io/badge/Framework-Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)
![Language](https://img.shields.io/badge/Language-Dart-0175C2?style=flat-square&logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey?style=flat-square)

---

## 📖 About the Project

**Bloom** is a mobile-first marketplace designed to connect customers with local florists and gift vendors for fast, seamless ordering. The goal is to combine a clean, intuitive shopping experience with reliable quick-commerce workflows—from browsing bouquets by occasion to real-time checkout and delivery tracking.

> **Note:** This repository is actively under development. The current focus is on refining the **mock UI**, navigation flow, and reusable Flutter widgets before wiring up backend services, authentication, and payment gateways.

---

## ✨ Key Features (Current & Planned)

### Implemented / In Progress
- **Modern Mock UI:** Clean, responsive product browsing screens designed for mobile viewports.
- **Cross-Platform Foundation:** Structured with Flutter to target both Android and iOS from a single codebase.
- **Modular Widget Architecture:** Reusable UI components for easier iteration and scaling.

### Planned Features
- **Catalog & Discovery:** Category filtering (bouquets, plants, combos, occasion gifts), search, and curated collections.
- **Product Detail Views:** High-resolution image galleries, customization notes, pricing, and delivery ETA estimates.
- **Cart & Checkout Flow:** Dynamic cart state management, address selection, and order summaries.
- **Authentication & User Profiles:** Sign-in/sign-up, saved addresses, and order history.
- **Backend & API Integration:** REST API integration for live inventory, vendor listings, and order management.
- **Payments & Tracking:** Payment gateway integration (e.g., Razorpay) and live order status updates.

---

## 🛠️ Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Framework** | [Flutter](https://flutter.dev/) |
| **Language** | [Dart](https://dart.dev/) (87.5%) |
| **Native / Build Support** | C++ (6.3%), CMake (4.9%), Swift (0.5%), HTML (0.4%), C (0.4%) |
| **Version Control** | Git & GitHub |

---

## 📁 Project Structure

```text
Bloom/
└── bloom_app/            # Main Flutter application directory
    ├── lib/              # Dart source code (screens, widgets, models, theme)
    ├── android/          # Android native project configuration
    ├── ios/              # iOS native project configuration
    ├── assets/           # Images, icons, and static assets (if configured)
    └── pubspec.yaml      # Dependencies and Flutter configuration
