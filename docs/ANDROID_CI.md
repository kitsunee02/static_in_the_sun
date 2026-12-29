# Android CI

The `Build Android debug APK` workflow is manual and exports a debug APK.
It installs the Godot 4.8 export templates, JDK 17 and the Android SDK
components listed by the Godot 4.8 documentation.

The debug keystore is generated temporarily on the GitHub runner. It is for
testing only.

For a public release:
1. Create and securely back up a release keystore.
2. Store the keystore and passwords as GitHub Actions secrets.
3. Configure a separate release workflow that reads those secrets only at
   runtime.
4. Never commit a keystore, signing password or decoded key file.
5. Keep the signing identity stable between app updates.

A debug APK is not a Play Store release artifact. Play Store publishing may
require an Android App Bundle and release signing.
