#!/bin/bash

# ==========================================
# 🛠️ KONFIGURASI (UBAH BAGIAN INI SAJA)
# ==========================================
APP_DIR="/mnt/HDD/DATA_SERVER/nama-project-nextjs"
PM2_APP_NAME="nextjs-app" # Nama aplikasi yang terdaftar di pm2 list
# ==========================================

echo "🚀 Memulai proses deployment Next.js di: $APP_DIR"

# Masuk ke folder project
cd $APP_DIR || { echo "❌ Folder tidak ditemukan!"; exit 1; }

# 1. Install/Update dependensi Node.js
echo "📦 Menginstal NPM dependencies..."
npm install

# 2. Build aplikasi Next.js untuk Production
echo "🏗️ Mem-build aplikasi Next.js (Ini mungkin memakan waktu)..."
npm run build

# 3. Restart aplikasi di PM2
echo "🔄 Me-restart aplikasi PM2 ($PM2_APP_NAME)..."
pm2 restart $PM2_APP_NAME

# 4. Simpan status PM2 agar aman saat STB reboot
pm2 save    

echo "✅ BOOM! Deployment Next.js Selesai!"