import 'package:firebase_core/firebase_core.dart';

Future<void> initializeFirebase() async {
  const apiKey = String.fromEnvironment('FIREBASE_API_KEY');
  const appId = String.fromEnvironment('FIREBASE_APP_ID');
  const messagingSenderId = String.fromEnvironment(
    'FIREBASE_MESSAGING_SENDER_ID',
  );
  const projectId = String.fromEnvironment('FIREBASE_PROJECT_ID');

  if (apiKey.isEmpty ||
      appId.isEmpty ||
      messagingSenderId.isEmpty ||
      projectId.isEmpty) {
    throw StateError(
      'Перед запуском задайте FIREBASE_API_KEY, FIREBASE_APP_ID, '
      'FIREBASE_MESSAGING_SENDER_ID и FIREBASE_PROJECT_ID из настроек '
      'Firebase-проекта.',
    );
  }

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: apiKey,
      appId: appId,
      messagingSenderId: messagingSenderId,
      projectId: projectId,
    ),
  );
}
