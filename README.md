# 🧺 Laundry Ku App

**Laundry Ku** adalah aplikasi mobile berbasis **Flutter** yang dirancang untuk membantu pengelolaan layanan laundry secara digital dan sederhana.  
Aplikasi ini memungkinkan pengguna untuk melakukan pemesanan laundry, melihat total biaya secara otomatis, serta memantau riwayat pesanan mereka secara real-time.

Aplikasi ini terintegrasi dengan **Supabase** sebagai backend, yang berfungsi untuk:
- Autentikasi pengguna (Login & Register)
- Penyimpanan data pesanan laundry
- Manajemen data berbasis user (Row Level Security)

---

## 📱 Fitur Aplikasi

- 🔐 Login & Register pengguna
- 🧺 Pemesanan layanan laundry
- ⚖️ Input berat laundry (Kg)
- 💰 Perhitungan total harga otomatis
- 📜 Riwayat pesanan laundry

---

## 🖼️ Screenshot Demo


(Screenshot disimpan di folder `screenshots`)

---

## 📦 Link APK / AAB (Testing)

- APK: [https://drive.google.com/drive/folders/12CatubTSvYqAwYl6ImNTgSC4C-dLEK5K]  

---

## ▶️ Cara Menjalankan Aplikasi

```bash
git clone https://github.com/username/laundry-ku-app.git
cd laundry-ku-app
flutter pub get
flutter run
```

---

## 🗄️ Database Schema (Supabase)

### Table: orders

| Field | Type |
|------|------|
| id | uuid |
| user_id | uuid |
| layanan | text |
| berat | numeric |
| total | integer |
| status | text |
| created_at | timestamp |

```sql
create table orders (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users(id),
  layanan text,
  berat numeric,
  total integer,
  status text default 'diproses',
  created_at timestamp default now()
);
```

---

## 🛠️ Teknologi

- Flutter
- Dart
- Supabase

---

## 👨‍💻 Developer

Nama: Teguh Ardiansyah  
Tahun: 2025
