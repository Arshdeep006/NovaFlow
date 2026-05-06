# NovaFlow

NovaFlow is a modern, premium AI-powered student productivity assistant iOS application built with SwiftUI, SwiftData, and MVVM architecture.

## Features
- **Smart Dashboard**: Daily tasks, upcoming deadlines, study streak, and dynamic metrics.
- **AI Note Summarizer**: Paste study notes to generate AI summaries, extract key points, and learn faster.
- **Focus Timer**: Pomodoro-style focus system with animated circular timer, fluid transitions, and haptic feedback.
- **Smart Study Planner**: Generates automatic study schedules based on your subject, hours, and deadlines.
- **Analytics Dashboard**: SwiftUI Charts showing productivity graphs, weekly focus trends, and study consistency.
- **Profile & Settings**: User preferences, dark mode toggles, and daily goals.
- **Onboarding**: A beautiful multi-step interactive introduction for new users.

## Architecture
This project follows a clean **MVVM (Model-View-ViewModel)** architecture built for iOS 17+.
- `Models/`: SwiftData models (`@Model`).
- `ViewModels/`: Business logic and state management (`@MainActor`, `ObservableObject`).
- `Views/`: Modular SwiftUI views (`DashboardView`, `TimerView`, `NotesView`, etc.).
- `Components/`: Reusable, modular UI components (`GlassCard`, `ProgressRing`, `PrimaryButton`).
- `Services/`: Abstractions for external dependencies (`AIService`, `NotificationManager`).
- `Utils/`: `Theme` system (Colors, Typography), `Constants`, and `MockData`.
- `App/`: Entry point, global `AppEnvironment`, and Widget structure stubs.

## Setup Instructions

### 1. Opening in Xcode (macOS)
Since this project was scaffolded on Windows, it exists as a raw, structured source tree. To build and run it:
1. Open **Xcode** on a Mac and create a new **App** project named `NovaFlow`.
2. Select **SwiftUI** as the interface and **SwiftData** for storage.
3. Delete the default generated Swift files inside the Xcode project group.
4. Drag and drop the folders from this repository (`App`, `Models`, `ViewModels`, `Views`, `Components`, `Services`, `Utils`) directly into the Xcode project navigator. Ensure "Copy items if needed" is checked.
5. In your project settings, make sure `App/NovaFlowApp.swift` is recognized as the main entry point (remove any duplicate `@main` files).
6. Build and run (Cmd + R) in the iOS Simulator.

### 2. VS Code Workflow (Windows/Linux)
If you want to continue editing UI on Windows before moving to Xcode:
1. Open the project root in **VS Code**.
2. Install the **Swift** extension by Swift Server Work Group.
3. You get full syntax highlighting and auto-formatting.
4. Note: You cannot compile or see SwiftUI previews on Windows natively. However, the code is structured flawlessly to compile on a Mac.

### 3. GitHub Upload Steps
To upload this repository to GitHub from your local machine:
```bash
git init
git add .
git commit -m "Initial commit: NovaFlow MVVM SwiftUI Architecture"
git branch -M main
git remote add origin <YOUR_GITHUB_REPO_URL>
git push -u origin main
```
*Note: A proper `.gitignore` specifically tailored for iOS/macOS development has already been included in this directory to prevent pushing unnecessary files.*

## Visual Design & Polish
- **Dark Mode First**: Optimized for sleek OLED aesthetics with deep black backgrounds (`#000000`) and glassmorphism overlays (`.ultraThinMaterial`).
- **Mesh Gradients**: Uses soft animated mesh gradients on the onboarding flow.
- **Typography**: Apple's rounded San Francisco font for modern, friendly headings.
- **Haptics**: Centralized `HapticUtility` for subtle feedback on interactions.
- **Micro-Animations**: Shrink-to-click buttons, pulsing active timers, and smooth skeleton loaders.

## App Icon Concepts
If you are preparing this for the App Store, here are 3 recommended design concepts for the NovaFlow App Icon:
1. **The Flow Gradient**: A sleek, dark purple/lavender gradient background with a minimalistic white spark (`sparkles` icon) in the center.
2. **The Pomodoro Ring**: A dark glassmorphic square with a neon-glowing circular progress ring intersecting a stylized 'N'.
3. **The Brain/AI**: An abstract geometric representation of a brain built from overlapping transparent rounded rectangles, emphasizing the AI note-taking aspect.

## Screenshots (Placeholders)
*(When uploading to GitHub, replace these with actual simulator screenshots)*
- **[Screenshot 1]**: Splash Screen transitioning to Onboarding.
- **[Screenshot 2]**: Dashboard showing glassmorphism cards and daily streak.
- **[Screenshot 3]**: AI Note Summarizer extracting key points.
- **[Screenshot 4]**: Pomodoro Focus Timer with animated ring.
