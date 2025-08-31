# 💬 Chat App

A real-time 1-on-1 chat application built with Flutter. This app leverages Firebase for phone authentication, Firestore for message storage, and Firebase Cloud Messaging (FCM) for push notifications. It also syncs with the user's contacts to identify registered users, and follows a clean architecture pattern for scalable and maintainable code.

---

## ✨ Features

- 📞 **Phone authentication** via **Firebase**
- 💬 **1-on-1 real-time chat** using **Firestore**
- 📇 Sync with phone contacts to detect registered users
- 🔔 **Push notifications** with **Firebase Cloud Messaging (FCM)**
- ⚙️ **Runtime permissions** handling for contact access
- 🧼 Clean Architecture for maintainability and scalability
- 📱 Beautiful and responsive UI

---

## 🚀 Installation

### ⚙️ Prerequisites

- ✅ [Flutter SDK](https://flutter.dev/docs/get-started/install)
- ✅ [Firebase project](https://console.firebase.google.com/)
- ✅ Emulator or physical device

### 🛠️ Setup Instructions

#### 1. Clone the repository

- git clone https://github.com/your-username/chat_app.git
cd chat_app

2. **Install dependencies**
   - flutter pub get
     
## 🔧 Step 3: Configure Firebase

1. Create a project on [Firebase Console](https://console.firebase.google.com/)
2. Enable the following services:
   - ✅ **Phone Authentication**
   - 🗃️ **Cloud Firestore**
   - 🔔 **Firebase Cloud Messaging (FCM)**

3. Download and add:
   - `google-services.json` → Place in `android/app`
   - `GoogleService-Info.plist` → Place in `ios/Runner`

---

## 🔑 Firebase Setup

### ✅ Enable Phone Authentication

- Go to **Authentication** → **Sign-in method**
- Enable **Phone**

---

## 🔒 Permissions

### 📇 Contacts Access

- The app requests **runtime permission** to read contacts.
- It matches contacts with registered users in Firestore.

---

## 🧠 How It Works

### 🔐 Authentication

- Users sign in via **Phone Number**.
- Firebase handles the OTP verification process.
- User data is stored in the Firestore `users` collection.

### 👥 Contact Matching

- App fetches phone contacts (with permission).
- Compares contact numbers with `users` collection in Firestore.
- Displays only contacts that are already registered.

### 💬 Chat System

- Chats and messages are stored in **Cloud Firestore**.
- Messages are saved in a `messages` subcollection under each `chat`.
- The parent `chats` document stores metadata like `lastMessage` and `updatedAt`.

### 🔔 Push Notifications

- Integrated using **Firebase Cloud Messaging (FCM)**.
- Works in **foreground**, **background**, and **terminated** states.
- Each user has a push notification token saved and updated in Firestore.

### 🧼 Architecture

Implements **Clean Architecture** with the following layers:

- **Domain Layer**: Business logic, use cases, entities
- **Data Layer**: Firebase services, repositories
- **Presentation Layer**: UI, widgets, state management

---

## 📦 Dependencies

| Package                | Purpose                        |
|------------------------|--------------------------------|
| `firebase_auth`        | Phone authentication           |
| `cloud_firestore`      | Firestore database             |
| `firebase_messaging`   | Push notifications             |
| `contacts_service`     | Access phone contacts          |
| `permission_handler`   | Runtime permissions            |
| `flutter_bloc` / `riverpod` | State management         |
| `flutter/material`     | UI components and widgets      |

---

## 🔧 TODO

- 📸 Add media (image/audio) message support
- ✅ Message read receipts
- 👥 Group chat functionality
- 🔍 Search messages and users
- 🕓 Message status indicators (sent/delivered/read)

   
