# OzonBerries

Flutter-приложение с каталогом товаров и питомцев, регистрацией по email и
избранным, сохранённым в Firebase Authentication и Cloud Firestore.

## Подготовка Firebase

1. Создайте Firebase-проект и зарегистрируйте приложения для нужных платформ.
   Для Android используйте application ID
   `com.example.flutter_application_1`.
2. В Firebase Authentication включите способ входа «Электронная почта/пароль».
3. Создайте базу Cloud Firestore.
4. Перед запуском передайте значения `apiKey`, `appId`, `messagingSenderId` и
   `projectId` из настроек Firebase как Dart defines. Например:

   ```powershell
   flutter run -d chrome `
     --dart-define=FIREBASE_API_KEY=YOUR_API_KEY `
     --dart-define=FIREBASE_APP_ID=YOUR_APP_ID `
     --dart-define=FIREBASE_MESSAGING_SENDER_ID=YOUR_MESSAGING_SENDER_ID `
     --dart-define=FIREBASE_PROJECT_ID=YOUR_PROJECT_ID
   ```

   Для запуска на другой платформе используйте те же параметры с её device ID.
   Firebase-конфигурация приложения не является секретом; доступ к данным
   необходимо ограничивать правилами Firestore.

Рекомендуемые правила Firestore для пользовательских избранных:

```text
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId}/favorites/{favoriteId} {
      allow read, write: if request.auth != null
                         && request.auth.uid == userId;
    }
  }
}
```
