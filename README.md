# Popcorn_Plus

## ภาษาไทย
Popcorn_Plus เป็นแอป Flutter สำหรับค้นหาและติดตามหนัง/อนิเมะ
ออกแบบ UI ให้ใช้งานง่ายบนมือถือ พร้อมระบบล็อกอินด้วย Firebase
และดึงข้อมูลหนังจาก TMDB

### ฟีเจอร์
- ค้นหาและสำรวจหนัง/อนิเมะ
- หน้ารายละเอียดหนังและผลการค้นหา
- ระบบล็อกอิน Firebase (อีเมล/Google)
- หน้าข้อมูลโปรไฟล์และการตั้งค่า

### เทคโนโลยี
- Flutter (Dart)
- Firebase (Auth, Firestore)
- TMDB API
- Node.js/Express (Backend เสริมใน `movie-api`)

### โครงสร้างโปรเจ็กต์
- `lib/` โค้ด Flutter
- `assets/` รูปและไอคอน
- `movie-api/` Backend เสริม (Node.js + MongoDB)

### เริ่มใช้งาน (Flutter)
1. `flutter pub get`
2. `flutter run`

### เริ่มใช้งาน (API)
1. `cd movie-api`
2. `npm install`
3. สร้างไฟล์ `.env` โดยกำหนด:
   - `MONGODB_URI`
   - `TMDB_KEY`
4. `npm run dev`

### หมายเหตุ
- ห้าม commit ไฟล์ `.env`
- หากตั้งค่า Firebase ใหม่ ให้แก้ที่ `lib/firebase_options.dart`

---

## English
Popcorn_Plus is a Flutter app for discovering movies and anime with a clean,
mobile-first UI. It integrates Firebase authentication and uses TMDB data for
movie discovery and details.

### Features
- Movie and anime discovery
- Search with results and detail views
- Firebase authentication (email and Google sign-in)
- Profile and settings screens

### Tech Stack
- Flutter (Dart)
- Firebase (Auth, Firestore)
- TMDB API
- Node.js/Express (optional backend in `movie-api`)

### Project Structure
- `lib/` Flutter app source
- `assets/` images and icons
- `movie-api/` optional backend API (Node.js + MongoDB)

### Quick Start (Flutter)
1. `flutter pub get`
2. `flutter run`

### Quick Start (API)
1. `cd movie-api`
2. `npm install`
3. Create `.env` with:
   - `MONGODB_URI`
   - `TMDB_KEY`
4. `npm run dev`

### Notes
- Do not commit `.env` files.
- Update Firebase configuration in `lib/firebase_options.dart` if needed.
