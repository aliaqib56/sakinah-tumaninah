# Sakinah Tuma'ninah (سَكِينَة وَطُمَأْنِينَة)

A calm, offline-first **Flutter Android app** uniting:
- **Morning, Evening & Peace/Relief Adhkar** (tap-to-count, haptics, saved locally)
- **Ruqyah Shariah** — dedicated sections for **Evil Eye & Hasad**, **Sihr & Sihr-at-Tafreeq**, **Shifa & Sakina**, and **Sunnah Guide** with **3 reciters** (*Mishary Rashid Alafasy*, *Maher Al-Muaiqly*, *Saad Al-Ghamdi*) via verified HTTPS streams from `EveryAyah.com`
- **Regional Namaz (Prayer) Timings** — **100% offline** astronomical calculation via `adhan` with **Hanafi / Shafi'i** Asr option, 8 calculation methods, 28 offline global city presets, and optional approximate on-device GPS (accessible from the Home banner or the top AppBar mosque button)
- **Digital Tasbeeh Counter** with radial progress, gentle vibration, presets, `-1` undo, custom Zikr creator, & totals
- **Zikr-e-Qalbi Sanctuary (Naqshbandi Ahlus-Sunnah)** — always-calm emerald focus timer, smooth breathing guidance, interactive **Lataif-e-Sitta** chest map, and **Adab** guide sheet
- **All 3 Languages:** **English (`EN`)**, **Urdu (`اردو`)**, and **Arabic (`العربية`)** with automatic **RTL / LTR** switching
- **2 Themes:** *Tahajjud Sanctuary* (dark emerald & gold) and *Fajr Mist* (warm light)
- **Automated Test Suite (`test/`):** Unit tests for prayer calculations, storage, and multilingual data + full end-to-end widget flow tests on a 360×640 viewport.

---

## Security & Privacy Design
This app is built from readable open source code with **zero ads, zero analytics, zero Firebase, zero trackers, and zero obfuscated binaries**:

| Permission / Setting | Why It Exists |
|---|---|
| `INTERNET` | Only to stream HTTPS Quran audio from `everyayah.com` when you press Play |
| `VIBRATE` | Gentle tactile Tasbeeh tap feedback |
| `ACCESS_COARSE_LOCATION` | Optional approximate city-level location for offline Namaz times (never sent anywhere) |
| `usesCleartextTraffic="false"` | Blocks insecure HTTP globally (`network_security_config.xml`) |
| `allowBackup="false"` | Prevents unrequested cloud extraction of app data |

No camera, microphone, contacts, SMS, or external storage permissions are requested.

---

## How to Build & Install Your Verified `.apk` Safely

> Your HP EliteBook 840 G3 (8 GB RAM) does not currently have Flutter, Android Studio, or Java installed — so **Option 1 (free cloud build via GitHub Actions)** is the fastest, cleanest, and safest way to compile your `.apk` with zero laptop slowdown.

### Option 1 — Free Cloud Build (Recommended)
1. Create a **private repository** on [GitHub](https://github.com/new) named `sakinah-tumaninah`.
2. Upload this entire `sakinah_tumaninah` folder (including the hidden `.github/workflows/build-android.yml` file).
3. Go to the repository's **Actions** tab → click **Build Verified Android APK** → it runs automatically on a clean Ubuntu runner.
4. When it turns green (~4–6 minutes), download the artifact **`SakinahTumaninah-Android-APK`**, which contains:
   - `SakinahTumaninah-release.apk`
   - `SHA256SUMS.txt` (verify integrity before installing!)
5. Verify the checksum in PowerShell (optional but recommended):
   ```powershell
   Get-FileHash .\SakinahTumaninah-release.apk -Algorithm SHA256
   ```
   Confirm it matches the hash inside `SHA256SUMS.txt`.
6. Copy `SakinahTumaninah-release.apk` to your Android phone, tap to install (enable *Install unknown apps* just for your file manager during install, then turn it back off), and keep **Google Play Protect** enabled.

### Option 2 — Local Build on Your PC
If you prefer compiling directly on Windows (requires ~10+ GB free disk space):
1. Install **Git**, **OpenJDK 17**, **Flutter SDK (stable)**, and **Android SDK Command-line Tools**.
2. Open a terminal inside this folder and run:
   ```powershell
   flutter create --platforms=android --org com.sakinahtumaninah.app --project-name sakinah_tumaninah .
   flutter pub get
   flutter analyze
   flutter build apk --release --target-platform android-arm64,android-arm
   ```
3. Your APK will be at `build\app\outputs\flutter-apk\app-release.apk`.

---

## Care & Adab Note
- Zikr and Ruqyah offer spiritual comfort, stillness, and protection. For persistent depression, severe anxiety, or medical symptoms, also consult a qualified doctor or counselor.
- Deeper Naqshbandi Ahlus-Sunnah *Lataif* and *Muraqabah* practices are best learned under a trustworthy Shaykh / Murshid.
