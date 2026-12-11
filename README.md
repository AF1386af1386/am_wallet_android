# AM Wallet — Android Demo

This is a **visual/demo-only** Flutter application. It does not connect to a backend, blockchain, wallet provider, or payment service. Promo-code checks and withdrawal actions are simulated and do not issue credit or send transactions.

## Included
- Persian RTL interface with dark navy / gold styling
- Dashboard, promo-code page, TRC20-only withdrawal page, and activity history
- No real funds, keys, seed phrases, or blockchain transactions
- Android build workflow for a release APK

## Build APK online with GitHub Actions
1. Create a GitHub repository and upload the contents of this project (the `pubspec.yaml`, `lib/`, and `.github/` folders must be at the repository root).
2. Open **Actions** → **Build AM Wallet Demo APK** → **Run workflow**.
3. When the run succeeds, open its run page, scroll to **Artifacts**, and download `AM_Wallet_Demo_APK`.
4. Extract `app-release.apk` from the downloaded artifact and install it on Android.

The workflow generates the standard Android runner, uses Java 17 and Flutter stable, sets Android minimum SDK to 24 (Android 7.0), runs `flutter analyze`, and builds a release APK.

## Important
- The APK is a demo, not a production wallet.
- No real deposit or withdrawal is implemented.
- Withdrawals are shown as TRC20 only, per the current product requirements.
- Before real-money use, implement and independently audit authentication, 2FA, promo issuance/redemption, an atomic ledger, withdrawal controls, treasury backing, signing-key isolation, monitoring, and recovery.
