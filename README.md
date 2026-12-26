# VIDEO TRANSLATOR VIP — Android prototype

This is a buildable Flutter UI prototype. It supports choosing a local video and shows the requested configuration:
- Source language: auto detect
- Target language: Khmer
- Output: subtitles + voice dubbing
- Intended operation: offline, no API

**Important:** the offline AI pipeline is not implemented yet. Whisper speech recognition, an offline translation model, Khmer TTS, subtitle rendering, and MP4 export still need to be integrated and tested on the target Android device. This ZIP does not yet produce translated videos.

## Build APK with GitHub Actions (phone-only)
1. Create a new public or private GitHub repository named `video-translator-vip`.
2. Extract this ZIP on your phone.
3. Upload the extracted project contents to the repository root. Include the hidden `.github/workflows/android.yml` folder/file.
4. Open the repository's **Actions** tab.
5. Select **Build Android APK** and tap **Run workflow** (or wait for the push build).
6. When it finishes, open the run and download the artifact named `video-translator-vip-apk`. The APK is inside the downloaded artifact ZIP.

If GitHub's mobile upload page hides `.github`, create `.github/workflows/android.yml` using **Add file → Create new file**, then paste the workflow content from this ZIP's file.
