#!/bin/bash
set -e

cd "$(dirname "$(realpath "$0")")"

clear
echo "========================================"
echo "           DOOM-CORE OS"
echo "         SHUTDOWN SEQUENCE"
echo "========================================"

sudo -v

echo "[1/4] Stopping dashboard backend..."

if pkill -f '^python3 dashboard/server.py$'; then
    echo "[OK] Backend stopped."
else
    echo "[INFO] Backend already stopped."
fi

unload_module() {
    if lsmod | grep -q "^$1 "; then
        sudo rmmod "$1"
        echo "[OK] $1 unloaded."
    else
        echo "[INFO] $1 already unloaded."
    fi
}

echo "[2/4] Deactivating device driver..."
unload_module group_dev

echo "[3/4] Deactivating memory module..."
unload_module memstat

echo "[4/4] Deactivating scheduler module..."
unload_module schedinfo

echo "========================================"
echo "     DOOM-CORE OS SERVICES OFFLINE"
echo "       POWER BEGINS AT THE CORE"
echo "========================================"
echo "Custom kernel remains active."
