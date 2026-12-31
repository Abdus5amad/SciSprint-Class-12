# BioSprint

> **"Understand Biology. Remember Faster."**

A production-ready offline Android learning app built with **Flutter** for **NCERT Class 10 Science Biology** (by **BootScreen Labs**).

## Features

- **Custom Branding & Material 3 Design**: Minimal DNA-leaf emerald logo, emerald green (`#16A36A`) & soft ivory (`#F8FAF7`) palette, rounded cards, smooth transitions, and full **Light & Dark themes**.
- **Animated Splash & Onboarding**: Personalised student name, daily study goal, Class 10 Biology setup, and Skip option.
- **Home Dashboard**: Time-of-day greeting, Continue Learning hero card, learning streak, daily goal tracker, overall & chapter progress rings, quick actions, and recently studied topics.
- **Quick Notes (Core Feature)**: Covers all 5 rationalised NCERT Class 10 Science Biology chapters:
  - **Chapter 5:** Life Processes
  - **Chapter 6:** Control and Coordination
  - **Chapter 7:** How do Organisms Reproduce?
  - **Chapter 8:** Heredity
  - **Chapter 13:** Our Environment
  - Every topic includes: intro, concise line-by-line notes, core concept explanation, definitions, terminology, daily-life examples, exam-focused points, common student mistakes, and **4–5 topic-specific practice questions** with instant feedback and explanations.
- **15 Zoomable Vector Scientific Diagrams**: Pinch-to-zoom & fullscreen `CustomPainter` diagrams (100% offline): Photosynthesis, Amoeba Nutrition, Human Digestive System, Human Respiratory System, Heart & Double Circulation, Nephron, Neuron, Reflex Arc, Human Brain, Flower Structure, Male & Female Reproductive Systems, Monohybrid Cross, Sex Determination, and Energy Pyramid (10% Law).
- **Smart Flashcards**: 3D flip animation, chapter decks, **Daily 10-Card Challenge**, **Random Mix**, **Need Revision (Difficult)**, **Saved Cards**, and **SM-2 spaced repetition**.
- **Practice & Timed Mock Tests**: Chapter-wise tests and Full Syllabus Grand Mock Test with live timer, accuracy, time taken, weak topics, and full answer explanations.
- **Exam Booster**: 1-Page Chapter Revision, Frequently Tested Concepts, Important Differences tables, Diagrams Gallery, Key Definitions, and clearly labeled NCERT-based Short & Long Answer Q&As.
- **Profile, Bookmarks & Mistake Notebook**: Offline persistence via `SharedPreferences`, saved topics/cards/questions, mistake review notebook, dark mode toggle, daily goal editor, and progress reset.

## Download APK & AAB

Download the built Android **APK** (direct install) and **AAB** (Google Play Store bundle) from the **[GitHub Releases](https://github.com/Abdus5amad/SciSprint-Class-12/releases)** page of this repository, or from **Actions → Build Android APK & AAB**.

> **Note for Play Store upload:** Release builds generated in CI/dev use debug signing for instant testing. Before publishing the `.aab` to Google Play Console, generate your own upload keystore and configure `android/key.properties` and `signingConfigs.release` in `android/app/build.gradle.kts`.

## Local Development

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
flutter build appbundle --release
```
