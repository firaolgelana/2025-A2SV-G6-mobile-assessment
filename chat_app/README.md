# Flutter Authentication App (Clean Architecture)

A Flutter authentication application built using **Clean Architecture principles** with `BLoC` state management.  
This project demonstrates a scalable and testable architecture for login, signup, and secure session handling.

---

##  Features
- **Sign In** and **Sign Up** functionality
- **Secure Token Storage** using `flutter_secure_storage`
- **Form Validation** (email, password strength, etc.)
- **BLoC Pattern** for predictable state management
- **Clean Architecture** separation into layers:
  - Presentation (UI & State Management)
  - Domain (Entities & Use Cases)
  - Data (Repositories & Data Sources)
- **Error Handling** with `Either` (Failure/Success) approach
- Unit & widget tests for core features

---

## 🛠 Tech Stack
- **Flutter** (UI Framework)
- **Dart** (Programming Language)
- **flutter_bloc** (State Management)
- **flutter_secure_storage** (Secure local storage)
- **http** (API requests)

---

## Screenshots

### splash screen
![Splash Screen](images/splash_image.png)

### Sign Up page

![Sign UP page](images/sign_up.png)

### Sign In page

![Sign In page](images/login.png)