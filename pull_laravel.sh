#!/bin/bash

# ==========================================
# 🛠️ KONFIGURASI (UBAH BAGIAN INI SAJA)
# ==========================================
APP_DIR="/mnt/HDD/DATA_SERVER/cms-walldev-app"
GIT_BRANCH="main" # Ubah ke 'master' jika branch utamamu bernama master
# ==========================================

echo "🚀 Memulai proses deployment Laravel di: $APP_DIR"

# Masuk ke folder project
cd $APP_DIR || { echo "❌ Folder tidak ditemukan!"; exit 1; }

# 0. Tarik Update dari GitHub
echo "📥 Menarik update terbaru dari GitHub (Branch: $GIT_BRANCH)..."
# Mengamankan perubahan lokal (jika ada) agar tidak conflict
sudo -u www-data git stash
sudo -u www-data git pull origin $GIT_BRANCH || { echo "❌ Git pull gagal! Cek koneksi atau SSH Key."; exit 1; }

# 1. Install/Update dependensi PHP
echo "📦 Menginstal dependensi Composer..."
sudo -u www-data composer install --optimize-autoloader --no-dev

# 2. Bersihkan dan bangun ulang Cache Laravel
echo "🧹 Membersihkan dan mem-build ulang cache..."
sudo -u www-data php artisan optimize:clear
sudo -u www-data php artisan config:cache
sudo -u www-data php artisan event:cache
sudo -u www-data php artisan route:cache
sudo -u www-data php artisan view:cache

# 3. Jalankan Migrasi Database
echo "🗄️ Menjalankan migrasi database..."
sudo -u www-data php artisan migrate --force

# 4. Restart Queue/Worker
echo "🔄 Me-restart Queue Worker..."
sudo -u www-data php artisan queue:restart

# 5. Perbaiki Hak Akses Folder
echo "🔐 Mengatur ulang perizinan folder..."
chown -R www-data:www-data $APP_DIR
chmod -R 775 $APP_DIR/storage
chmod -R 775 $APP_DIR/bootstrap/cache

echo "✅ BOOM! Deployment Laravel Selesai!"