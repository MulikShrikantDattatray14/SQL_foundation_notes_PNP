# Google-only authentication: setup and release gates

Implemented client integration using the pinned Firebase modular browser SDK 12.0.0 and popup sign-in. Session persistence is per browser tab; cloud progress will be added in subsequent phases. Public learning notes remain publicly accessible on GitHub; authentication is for personal features, not protection of static files.

1. Create or select a dedicated Firebase project at https://console.firebase.google.com/.
2. Register a Web App and copy its public firebaseConfig object into portal/firebase-config.js instead of null. Never share service-account JSON, private keys, OAuth client secrets or access tokens.
3. Authentication > Sign-in method: enable Google only, configure support email, disable every other provider. Authentication > Settings > Authorized domains: add the actual GitHub Pages hostname (and localhost only for development if needed).
4. Create Firestore in production mode. Review and deploy firestore.rules to the selected project (not test-mode rules).
5. Verify sign-in, cancellation, blocked popup, reload, logout, non-Google account rejection, and two-user data isolation. Verify unauthenticated and cross-user reads/writes fail, unknown collections fail, and owner access succeeds. Test using emulator and real Google accounts before release.
6. Before enabling personal writes, define per-collection schema/size validation, implement and verify full account/data deletion including nested collections, and add tests. The current rules are an initial owner-isolation baseline, not a final production security approval.

No Firebase project is created or deployed by this commit. No user records are written. Google Sign-in stays disabled with null config. Do not merge for production before release gates pass.

References: https://firebase.google.com/docs/auth/web/google-signin and https://firebase.google.com/docs/rules/rules-and-auth
