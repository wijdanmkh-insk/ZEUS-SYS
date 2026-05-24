#!/bin/bash

echo "========================================="
echo "   ZEUS System Launcher & Auto-Updater   "
echo "========================================="

# 1. VALIDASI DAN INSTALASI GIT
if ! command -v git &> /dev/null
then
    echo "[!] Git belum terinstall. Menginstall Git sekarang..."
    sudo apt update && sudo apt install git -y
else
    echo "[✓] Git sudah terinstall."
fi

# 2. OTOMATISASI GITHUB PULL
PROJECT_DIR="$HOME/ZEUS"

if [ -d "$PROJECT_DIR" ]; then
    cd "$PROJECT_DIR" || exit
    echo "[*] Menarik pembaruan kode terbaru dari GitHub..."
    git pull origin rpi
else
    echo "[!] Folder project tidak ditemukan di $PROJECT_DIR."
    echo "[*] Membuat folder project pertama"
    mkdir -p "$PROJECT_DIR"
    echo "[*] Melakukan clone repository untuk pertama kali..."
    git clone https://github.com/wijdanmkh-insk/ZEUS-CV.git "$PROJECT_DIR"
    cd "$PROJECT_DIR" || exit
fi

# 3. JALANKAN PROGRAM UTAMA (Object Detection + Serial Comms)
echo "[*] Menjalankan Object Detection ZEUS di Raspberry Pi..."

# Masuk ke folder src tempat serial_bridge.py berada
cd "$PROJECT_DIR/src" || exit

# Cek virtual environment jika kamu menggunakannya di folder ZEUS induk
if [ -d "../venv" ]; then
    source ../venv/bin/activate
elif [ -d "venv" ]; then
    source venv/bin/activate
fi

# Eksekusi program utama RPi
python3 serial_bridge.py --serial-port /dev/ttyACM0 --baudrate 115200

echo "========================================="
echo "   Sistem ZEUS Selesai Dieksekusi       "
echo "========================================="