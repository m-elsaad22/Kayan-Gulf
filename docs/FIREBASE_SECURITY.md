# Firebase Security Guide — KAYAN

## 1. What Is in `lib/firebase_options.dart`?

`firebase_options.dart` contains **Firebase client configuration**: `apiKey`, `appId`, `projectId`,
`messagingSenderId`, and `storageBucket`.

**These values are NOT secrets.** Google publishes them intentionally and Flutter apps that use
Firebase bundle them in the final binary regardless of whether the file is in Git. See the official
explanation: <https://firebase.google.com/docs/projects/api-keys>

Committing `firebase_options.dart` to Git is the standard practice for Flutter projects.

---

## 2. What IS Secret and Must NOT Go in Git or Flutter Code

| Item | Why it is secret | Correct location |
|------|-----------------|------------------|
| Firebase Admin SDK service account key (`serviceAccountKey.json`) | Full admin access to Firestore, Auth, Cloud Storage | Backend environment variable / Secret Manager |
| `GOOGLE_APPLICATION_CREDENTIALS` env var value | Used by Admin SDK to authenticate | Server-side `.env`, never client |
| Any IAM role with `roles/editor` or `roles/owner` on the GCP project | Can modify billing and production data | Backend only |
| Private server keys for FCM (Legacy HTTP API) | Can send arbitrary push notifications | Backend only |

---

## 3. Firebase Security Rules

Security for KAYAN is enforced by **Firebase Security Rules**, not by hiding the client config.

### Firestore Rules (minimum for production)
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Admin writes require an admin custom claim
    match /admin/{doc=**} {
      allow read, write: if request.auth != null
        && request.auth.token.role == 'admin';
    }
    // User data: only the owner can read/write
    match /users/{userId}/{doc=**} {
      allow read, write: if request.auth != null
        && request.auth.uid == userId;
    }
    // Public product catalog: readable by anyone
    match /products/{productId} {
      allow read: if true;
      allow write: if request.auth != null
        && request.auth.token.role == 'admin';
    }
  }
}
```

### Storage Rules (minimum)
```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /public/{allPaths=**} {
      allow read: if true;
      allow write: if request.auth != null
        && request.auth.token.role == 'admin';
    }
    match /users/{userId}/{allPaths=**} {
      allow read, write: if request.auth != null
        && request.auth.uid == userId;
    }
  }
}
```

---

## 4. Admin Custom Claim Setup

To grant admin privileges to a user, run this **on the backend** (never in Flutter):

```js
// Using Firebase Admin SDK (Node.js example)
await admin.auth().setCustomUserClaims(uid, { role: 'admin' });
```

Flutter verifies the claim via:
```dart
final idToken = await user.getIdTokenResult();
final isAdmin = idToken.claims?['role'] == 'admin';
```

---

## 5. Environment Setup per Stage

### Local Development
- `google-services.json` is excluded from Git (`.gitignore`). Download it from the Firebase Console.
- Run `flutterfire configure` to regenerate `firebase_options.dart` if the project changes.
- Use the Firebase Emulator Suite for local testing:
  ```bash
  firebase emulators:start
  ```

### CI/CD
- Inject `google-services.json` as a CI secret (GitHub Actions `secrets.GOOGLE_SERVICES_JSON`).
- Write it to `android/app/google-services.json` before the build step.
- Do NOT commit this file; the `.gitignore` already excludes it.

### Production
- Use the production Firebase project (`gen-lang-client-0346607969`).
- Apply the Security Rules above in the Firebase Console.
- Enable App Check (reCAPTCHA v3 for web, Play Integrity for Android) to restrict API access to
  verified app binaries.

---

## 6. What Happens If the Client Config is Compromised?

Since it is public by design, there is no meaningful "compromise". An attacker who obtains the
client config can:

- **Try** to access Firestore/Storage — blocked by Security Rules if they are correct.
- **Try** to authenticate — blocked by Auth settings (phone/email verification, domain allow-list).

They **cannot**:
- Bypass Security Rules.
- Access the Admin SDK (requires the service account key, which stays on the backend).
- Read data they are not authorized to read under the rules above.

---

*Last updated: 2026-12-19 — KAYAN PR #59 Remediation*
