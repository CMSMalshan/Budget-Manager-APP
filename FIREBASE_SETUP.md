# Firebase Setup Guide for Budget & Expense Manager

## Prerequisites
- Flutter SDK installed
- Firebase CLI installed: `npm install -g firebase-tools`
- A Google/Firebase account

## Step 1: Install FlutterFire CLI
```bash
dart pub global activate flutterfire_cli
```

## Step 2: Login to Firebase
```bash
firebase login
```

## Step 3: Create Firebase Project
1. Go to https://console.firebase.google.com/
2. Click "Add Project"
3. Name it "budget-expense-manager"
4. Follow the prompts (you can disable Google Analytics if not needed)

## Step 4: Configure FlutterFire
Run this command in your project directory:
```bash
flutterfire configure
```
- Select your Firebase project
- Choose platforms: Android, iOS, Web, Windows (as needed)
- This creates `firebase_options.dart` automatically

## Step 5: Enable Firestore Database
1. In Firebase Console, go to "Build" → "Firestore Database"
2. Click "Create database"
3. Start in **test mode** (for development)
4. Choose a location closest to you

## Step 6: Update main.dart
Add Firebase initialization in main() function:

```dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
```

## Step 7: Install Dependencies
```bash
flutter pub get
```

## Step 8: Firestore Security Rules (for production)
In Firebase Console → Firestore Database → Rules:
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /expenses/{expenseId} {
      allow read, write: if request.auth != null;
    }
  }
}
```

## Firebase Service Usage

The app includes a `FirebaseService` class with these methods:

### Add Expense
```dart
await FirebaseService().addExpense({
  'categoryId': 'food',
  'note': 'Groceries',
  'amount': 54.30,
  'date': Timestamp.now(),
});
```

### Update Expense
```dart
await FirebaseService().updateExpense(documentId, {
  'amount': 60.00,
  'note': 'Updated groceries',
});
```

### Delete Expense
```dart
await FirebaseService().deleteExpense(documentId);
```

### Stream Expenses (Real-time)
```dart
FirebaseService().getExpensesStream().listen((snapshot) {
  for (var doc in snapshot.docs) {
    print(doc.data());
  }
});
```

## Common Issues

### Issue: "No Firebase App '[DEFAULT]' has been created"
**Solution**: Make sure `Firebase.initializeApp()` is called in `main()` before `runApp()`

### Issue: Permission denied
**Solution**: Update Firestore rules or enable test mode

### Issue: FlutterFire CLI not found
**Solution**: Add to PATH:
```bash
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

## Next Steps
1. Run `flutterfire configure` to generate firebase_options.dart
2. Update main() to initialize Firebase
3. Replace local _expenses list with Firebase streams
4. Test on your preferred platform

## Optional: Replace Local Data with Firebase

To fully integrate Firebase, you'll need to:
1. Replace `List<Expense> _expenses` with StreamBuilder
2. Update `_saveExpense()` to call `FirebaseService().addExpense()`
3. Update `_updateExpense()` to call `FirebaseService().updateExpense()`
4. Update `_deleteExpense()` to call `FirebaseService().deleteExpense()`

This allows real-time sync across devices and persistent cloud storage!
