# 🚀 Server Automation Scripts

Kumpulan bash script untuk mengotomatisasi proses deployment dan sinkronisasi (*pull*) repositori dari GitHub ke server (Production). 

Script ini dibagi menjadi dua kategori: **Deploy** (Full Process) dan **Pull** (Light Sync).

---

## 📂 Struktur File

| File | Deskripsi |
| :--- | :--- |
| `deploy_laravel.sh` | Full deployment Laravel: Git Pull, Composer Install, Optimize Cache, Migrate DB, Queue Restart, & Fix Permissions. |
| `deploy_next.sh` | Full deployment Next.js: Git Pull, NPM Install, Next Build, & PM2 Restart. |
| `pull_laravel.sh` | Sinkronisasi ringan Laravel: Hanya eksekusi Git Pull (tanpa build/migrate). Cocok untuk update text/view saja. |
| `pull_next.sh` | Sinkronisasi ringan Next.js: Hanya eksekusi Git Pull (tanpa build ulang). Cocok untuk update asset/public files. |

---

## ⚙️ Persyaratan Sistem

Sebelum menjalankan script ini, pastikan:
1. **Izin Eksekusi:** Semua script memiliki hak akses *executable*.
2. **SSH Key GitHub:** Server sudah terhubung dengan GitHub menggunakan SSH Key (bukan HTTPS) untuk menghindari *prompt password* saat proses pull.

---

## 🛠️ Cara Penggunaan

### 1. Memberikan Akses Eksekusi (Pertama Kali Saja)
Jalankan perintah berikut di terminal agar Linux mengenali file ini sebagai program yang bisa dijalankan:
```bash
chmod +x deploy_laravel.sh deploy_next.sh pull_laravel.sh pull_next.sh