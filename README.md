# TO DO App

A task manager built with **Flutter** and **Firebase**. Tasks are saved in the cloud for each user.

## Features

- Sign Up, Log In and password reset (Firebase Authentication)
- Add, tick and delete tasks, saved per user (Cloud Firestore)
- Task categories, progress bar and All / Active / Completed filters
- Profile screen with Sign Out

## Setup

The Firebase config files are not in this repository, so connect your own Firebase project:

1. Clone the project and run `flutter pub get`
2. Create a project at [console.firebase.google.com](https://console.firebase.google.com)
3. Run `flutterfire configure`
4. Enable **Email/Password** in Authentication
5. Create a Firestore database with these rules:
   ```
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /users/{userId}/tasks/{taskId} {
         allow read, write: if request.auth != null && request.auth.uid == userId;
       }
     }
   }
   ```
6. Run `flutter run` (Android 7.0 or higher)

## Author

Adoniyas Mita
