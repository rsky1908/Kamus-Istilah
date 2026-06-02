# ecoPedia 📊
### Kamus Istilah Ekonomi Indonesia — Flutter App

Aplikasi kamus ekonomi modern dengan tema **Emerald Green**, animasi halus, dan desain yang segar.

---

## Cara Jalankan

```bash
# 1. Masuk ke folder proyek
cd ecopedia

# 2. Install dependencies
flutter pub get

# 3. Jalankan di emulator / HP
flutter run

# 4. Build APK (opsional)
flutter build apk --release
# APK: build/app/outputs/flutter-apk/app-release.apk
```

**Login demo:** email apapun yang valid + password 8+ karakter  
Contoh: `demo@mail.com` / `12345678`

---

## Struktur Proyek

```
lib/
├── main.dart                     ← Entry point
├── models/
│   ├── term.dart                 ← Model istilah ekonomi
│   └── user.dart                 ← Model user (login/register)
├── data/
│   └── terms_data.dart           ← 24 istilah + kCategories
├── providers/
│   └── app_provider.dart         ← State: auth, filter, bookmark, tema
├── utils/
│   └── theme.dart                ← Emerald green light & dark theme
├── screens/
│   ├── splash_screen.dart        ← Halaman perkenalan + CTA button
│   ├── auth_screen.dart          ← Login & Register
│   ├── main_shell.dart           ← Bottom nav shell (animated)
│   ├── home_screen.dart          ← Kamus utama (search bar on top)
│   ├── term_detail_screen.dart   ← Halaman detail FULL PAGE (bukan popup)
│   ├── bookmark_screen.dart      ← Istilah tersimpan
│   └── profile_screen.dart       ← Profil user + pengaturan
└── widgets/
    └── term_card.dart            ← Card unik dengan animasi press & stagger
```

---

## Fitur Lengkap

| Fitur | Keterangan |
|---|---|
| 🌿 Splash Screen | Animasi floating logo + feature pills + tombol masuk kamus |
| 🔐 Login / Register | Validasi, simpan akun lokal, demo tanpa backend |
| 🔍 Search Bar | Di bagian atas, real-time filter |
| 🗂️ Filter Kategori | Chip scroll: Makro, Mikro, Pasar Modal, Moneter, Perdagangan |
| 🔤 Filter A–Z | Browse per huruf pertama |
| 📄 Detail Full Page | Slide-in page (bukan popup/bottom sheet) dengan konten lengkap |
| 🔖 Bookmark | Simpan favorit, badge counter di nav, persisten antar sesi |
| 👤 Profil | Avatar, statistik, toggle dark mode, info akun, logout |
| 🌙 Dark Mode | Toggle di profil, tersimpan otomatis |
| ✨ Animasi | Stagger list, press scale, slide page transition, floating logo |

---

## Tema Warna

| Token | Nilai | Kegunaan |
|---|---|---|
| Emerald | `#059669` | Aksen utama |
| Emerald Light | `#34D399` | Dark mode aksen |
| Emerald Dark | `#065F46` | Teks heading light |
| Emerald Surface | `#ECFDF5` | Background card light |
| Teal | `#0D9488` | Kategori Mikro |

---

## Dependencies

```yaml
dependencies:
  provider: ^6.1.1          # State management
  shared_preferences: ^2.2.2 # Simpan data lokal
  google_fonts: ^6.1.0       # Space Grotesk + Inter
```
