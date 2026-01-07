# My Notes App

A secure Notes application built with Flutter and Firebase, following Clean Architecture and using GetX for state management.

## Features

### Authentication
*   **Sign Up**: New user registration with email validation
*   **Login**: Secure login with Firebase Authentication
*   **Logout**: Clean logout with proper session management
*   **Password Visibility**: Toggle password visibility with eye icon
*   **Input Validation**: Email format validation and password strength checks
*   **Input Trimming**: Automatic whitespace removal from all inputs

### Notes Management
*   **Create Notes**: Add new notes with title and content
*   **Read Notes**: View all your notes in a clean list
*   **Update Notes**: Edit existing notes seamlessly
*   **Delete Notes**: Remove notes with confirmation dialog
*   **Real-time Sync**: Notes sync automatically with Firestore
*   **ID Storage**: Document IDs stored in Firestore for consistency

### User Experience
*   **Search**: Filter notes by title with clear button
*   **Confirmation Dialogs**: Delete confirmation to prevent accidents
*   **Snackbar Notifications**: Success and error feedback
*   **Focus Management**: Proper keyboard and focus handling
*   **Responsive UI**: Clean, modern interface with proper spacing

### Security
*   **User Isolation**: Users can only access their own notes
*   **Firestore Rules**: Server-side security rule enforcement
*   **Input Sanitization**: All inputs trimmed and validated

## Tech Stack

*   **Framework**: Flutter
*   **Language**: Dart
*   **Backend**: Firebase (Authentication, Firestore)
*   **State Management**: GetX
*   **Architecture**: Clean Architecture (Domain, Data, Presentation layers)

## Architecture Highlights

*   **Separate Controllers**: Independent LoginController and SignupController
*   **GetView Pattern**: All views extend GetView for automatic controller access
*   **Clean Architecture**: Strict separation of Domain, Data, and Presentation
*   **Use Cases**: Each business operation has its own use case
*   **Repository Pattern**: Abstract repositories with concrete implementations
*   **String Externalization**: All strings in app_strings.dart and constants.dart
*   **Reusable Components**: Common widgets and utilities

## Project Setup

1.  **Clone the repository**.
2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Configure Firebase**:
    *   Ensure you have the Firebase CLI installed.
    *   Run `flutterfire configure` in the project root and select your Firebase project.
    *   This will generate `lib/firebase_options.dart`.
4.  **Deploy Firestore Rules**:
    ```bash
    firebase deploy --only firestore:rules
    ```
5.  **Run the App**:
    ```bash
    flutter run
    ```

## Database Schema

### `notes` Collection

| Field | Type | Description |
| :--- | :--- | :--- |
| `id` | String | Document ID (stored as field) |
| `user_id` | String | UID of the owner |
| `title` | String | Title of the note |
| `content` | String | Content of the note |
| `created_at` | Timestamp | Creation time |
| `updated_at` | Timestamp | Last update time |

## Firestore Security Rules

The `firestore.rules` file contains security rules to ensure data privacy:

```javascript
rules_version = '2';

service cloud.firestore {
  match /databases/{database}/documents {
    // Notes collection - users can only access their own notes
    match /notes/{noteId} {
      // Allow read if the note belongs to the authenticated user
      allow read: if request.auth != null && 
                   resource.data.user_id == request.auth.uid;
      
      // Allow create if user_id matches authenticated user
      allow create: if request.auth != null && 
                     request.resource.data.user_id == request.auth.uid;
      
      // Allow update if note belongs to authenticated user
      allow update: if request.auth != null && 
                     resource.data.user_id == request.auth.uid;
      
      // Allow delete if note belongs to authenticated user
      allow delete: if request.auth != null && 
                     resource.data.user_id == request.auth.uid;
    }
    
    // Users collection (if needed)
    match /users/{userId} {
      allow read, write: if request.auth != null && 
                          request.auth.uid == userId;
    }
  }
}
```

## Code Quality Standards

*   ✅ No hard-coded strings (all in app_strings.dart or constants.dart)
*   ✅ No setState usage (GetX state management)
*   ✅ Business logic in controllers, not views
*   ✅ All views extend GetView
*   ✅ Input trimming on all form submissions
*   ✅ Proper focus management
*   ✅ Clean Architecture principles

## Development Decisions

*   **GetX**: Chosen for simplicity, route management, and reactive state
*   **Clean Architecture**: Strict separation for maintainability and testability
*   **Client-side Search**: Instant filtering for better UX (suitable for personal notes)
*   **Separate Controllers**: Login and Signup have independent state management
*   **Confirmation Dialogs**: Reusable dialog utility for consistency
