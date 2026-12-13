#!/bin/bash
set -e

cd "$(dirname "$(realpath "$0")")"

clear
echo "========================================"
echo "           DOOM-CORE OS"
echo "       POWER BEGINS AT THE CORE"
echo "              GROUP 01"
echo "========================================"

echo "[1/5] Checking custom kernel..."

if [ "$(uname -r)" != "5.15.180-G1-DOOM-CORE" ]; then
    echo "[ERROR] Please boot the DOOM-CORE kernel."
    exit 1
fi

echo "[OK] Custom kernel verified."

echo "[2/5] Activating kernel modules..."

sudo -v

load_module() {
    if lsmod | grep -q "^$1 "; then
        echo "[OK] $1 already loaded."
    else
        sudo insmod "$2"
        echo "[OK] $1 loaded."
    fi
}

load_module schedinfo module2-scheduler/schedinfo.ko
load_module memstat module3-memory-management/memstat.ko
load_module group_dev module4-device-driver/group_dev.ko

echo "[3/5] Verifying system calls..."

./module1-kernel-syscalls/test_syscalls

echo "[4/5] Starting dashboard backend..."

if curl -fsS --max-time 3 http://127.0.0.1:8080/api/status >/dev/null 2>&1; then
    echo "[OK] Backend already running."
else
    nohup python3 dashboard/server.py > dashboard/server.log 2>&1 &
fi

for i in {1..15}; do
    if curl -fsS --max-time 2 http://127.0.0.1:8080/api/status >/dev/null 2>&1; then
        break
    fi
    sleep 1
done

if ! curl -fsS --max-time 3 http://127.0.0.1:8080/api/status >/dev/null; then
    echo "[ERROR] Backend failed. Check dashboard/server.log"
    exit 1
fi

echo "[5/5] Launching DOOM-CORE OS..."

xdg-open http://127.0.0.1:8080 >/dev/null 2>&1 &

echo "========================================"
echo "     DOOM-CORE OS IS NOW ONLINE"
echo "       POWER BEGINS AT THE CORE"
echo "========================================"
