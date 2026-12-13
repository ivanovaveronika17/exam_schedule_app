# Exam Schedule App

A mobile application developed with Flutter and Dart for managing and viewing university exam schedules. The application provides students with an organized overview of upcoming exams, detailed exam information, and a countdown until each examination.

## Features

- **Exam Overview:** Displays all scheduled examinations in a structured list.
- **Chronological Sorting:** Automatically organizes exams by date and time.
- **Exam Details:** Provides detailed information about each examination.
- **Room Allocation:** Displays available examination rooms and highlights the assigned room.
- **Exam Countdown:** Calculates the remaining time until each upcoming examination.
- **Exam Status:** Visually distinguishes past examinations from upcoming ones.
- **Student Identification:** Displays the student's index number in the application header.

## Technology Stack

- Flutter
- Dart
- Material Design 3

## Project Structure

```text
lib/
├── main.dart
├── models/
│   └── exam.dart
├── screens/
│   ├── home_screen.dart
│   └── exam_details_screen.dart
└── widgets/
    └── exam_card.dart
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code

### Installation

Clone the repository:

```bash
git clone https://github.com/ivanovaveronika17/exam_schedule_app.git
```

Navigate to the project directory:

```bash
cd exam_schedule_app
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

## Application Screenshots

### Home Screen

![Home Screen](screenshots/home_screen.png)

### Future Exam Details

![Future Exam Details](screenshots/next_exam.png)

### Past Exam Details

![Past Exam Details](screenshots/past_exam.png)

## Implementation Details

The application follows a modular structure, separating data models, screens, and reusable UI components.

Exam information is represented through a dedicated `Exam` model containing the subject name, examination date and time, and available rooms. The application currently uses predefined static data.

## Project Context

Developed as part of a university laboratory exercise focused on Flutter application development.

## Author

Veronika Ivanova