# QuoteVault 🌟

**QuoteVault** is a premium, beautifully designed mobile application built with **Flutter** that delivers a daily dose of inspiration. It features a curated collection of quotes, robust authentication, real-time search, and social sharing capabilities, all wrapped in a sleek, modern "Glassmorphism" aesthetic.

---

## 📱 Features

### 1. **Authentication & User Management**
-   **Sign Up & Login**: Secure authentication powered by **Supabase**.
-   **Forgot Password**: Functional reset flow with email deep linking support.
-   **Profile Management**: Custom avatar generation (UI Avatars) and secure sign-out.

### 2. **Browse & Discover**
-   **Daily Quote**: A deterministic "Quote of the Day" that changes every 24 hours.
-   **Dynamic Feed**: Scroll through a rich list of quotes.
-   **Real-time Search**: instantly filter quotes by content or author as you type (debounced).
-   **Category Filtering**: Filter by categories like *Love, Motivation, Wisdom, Success, Humor*.

### 3. **Engagement**
-   **Favorites**: Heart your favorite quotes to save them to your personal collection (synced with Supabase).
-   **Rich Notifications**: Daily scheduled notifications (9:00 AM) featuring the Quote of the Day in a premium **BigText** expandable format.
-   **Test Notifications**: Trigger immediate test notifications from the Profile settings to preview the experience.

### 4. **Sharing**
-   **Share as Text**: Rapidly copy/share quote text to other apps.
-   **Share as Image**: automatically generate a beautiful, branded image card of the quote to share on Instagram/Stories.

---

## 🎨 Design & UI

-   **Glassmorphism**: Modern, translucent UI elements with blur effects.
-   **Typography**: Premium **Google Fonts** (*Playfair Display* for headings, *Manrope/Lato* for body).
-   **Animations**: Smooth transitions, loading states, and micro-interactions.
-   **Dark Theme**: A polished dark mode color palette with Gold accents (`#D4AF37`).

---

## 🤖 AI-Driven Development Journey

This project showcases a modern **Agentic Workflow**, utilizing a suite of AI tools to accelerate production from concept to deployment.

### 🧠 AI Workflow
1.  **Ideation & Design (Google Stitch)**: 
    -   Used **Google Stitch** to generat high-fidelity UI mockups via natural language prompts.
    -   *Design Source*: [View Stitch Project](https://stitch.withgoogle.com/projects/4888775450989711906)
2.  **Code Generation (Gemini)**: 
    -   Copied HTML/CSS structures from Stitch and used **Gemini** to translate them into responsive Flutter widgets and the custom `glassmorphism` theme.
3.  **Data Layer (Supabase AI)**: 
    -   Generated complex SQL scripts to seed the database with quotes using Supabase's AI SQL assistant.
4.  **Initial Setup (GitHub Copilot)**: 
    -   Bootstrapped the project structure and dependencies within Android Studio.
5.  **Agentic Engineering (Antigravity)**: 
    -   Utilized **Antigravity IDE** for complex, autonomous implementation of features like Authentication, Local Notifications, and Deep Linking, as well as fixing build errors and refactoring code.

### 🛠️ AI Tools Used
-   **Google Stitch**: UI Prototyping
-   **Gemini 2.0**: Code Translation (HTML -> Flutter)
-   **GitHub Copilot**: Boilerplate & Setup
-   **Antigravity**: Complex Logic & Agentic Coding
-   **Supabase AI**: SQL Generation

---

## 🛠 Tech Stack

-   **Frontend**: Flutter (Dart)
-   **State Management**: `flutter_riverpod` (Repository Pattern)
-   **Backend / Database**: Supabase (PostgreSQL, Auth)
-   **Local Notifications**: `flutter_local_notifications` (with Custom Timezone & Desugaring support)
-   **Sharing**: `share_plus`, `screenshot`, `path_provider`
-   **UI Assets**: `google_fonts`, `flutter_launcher_icons`

---

## 🚀 Getting Started

### Prerequisites
-   Flutter SDK installed (v3.x+)
-   Android Studio / VS Code
-   A connected device or emulator

### Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/amandhillon22/QuoteVault-Flutter-App.git
    cd quote_vault
    ```

2.  **Install Dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Run the App:**
    ```bash
    flutter run
    ```
    *Note: The app is configured with a demo Supabase project. For production, update `lib/main.dart` with your own `url` and `anonKey`.*

---

## ⚠️ Known Limitations

-   **Image Sharing on Emulator**: The `share_plus` feature for images may not trigger the native share sheet correctly on some Android emulators due to missing gallery/social apps. It works best on physical devices.
-   **Deep Linking Localhost**: The "Forgot Password" link may default to localhost in some email clients if not clicked on a mobile device where the `io.supabase.quotevault` scheme is registered.
-   **Tablet UI**: The design is optimized for mobile portrait mode and may not scale perfectly to large tablet screens.
-   **Decorative UI Elements**: Certain buttons or UI components (e.g., extended profile settings, bookmark folders) are decorative placeholders included to complete the visual design system, with functionality reserved for future updates.

---

## 📂 Project Structure

```
lib/
├── core/
│   ├── services/      # NotificationService, ShareService
│   ├── theme/         # AppTheme, Color Palettes
├── data/
│   ├── models/        # Quote Model
│   ├── repositories/  # Supabase Data Logic
├── providers/         # Riverpod Providers (QuotesNotifier)
├── ui/
│   ├── screens/       # Login, Home, Profile, ForgotPassword
│   ├── widgets/       # QuoteCard, QuoteOfTheDay, Inputs
└── main.dart          # Entry point & App Config
```

---

## 📸 Key Flows

1.  **Login**: Enter credentials or Sign Up.
2.  **Home**: View the "Quote of the Day" card. Scroll down for the feed.
3.  **Search**: Type in the top bar to filter instantly. Select a category chip.
4.  **Profile**: Tap the avatar to view settings. Tap "Daily Reminders" to test notifications.

---

*"Your daily source of wisdom."*
