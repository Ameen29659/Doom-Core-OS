import os
import json
import subprocess
from pathlib import Path
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

BASE = Path(__file__).resolve().parent
PROJECT = BASE.parent

def read_file(path):
    try:
        return Path(path).read_text()
    except OSError as e:
        return "Unavailable: " + str(e)

def run_test(path):
    try:
        result = subprocess.run(
            [str(path)],
            capture_output=True,
            text=True,
            timeout=5
        )
        return result.stdout + result.stderr
    except Exception as e:
        return "Unavailable: " + str(e)


def cpu_times():
    values = Path("/proc/stat").read_text().splitlines()[0].split()
    ticks = list(map(int, values[1:9]))
    return {
        "total": sum(ticks),
        "idle": ticks[3] + ticks[4]
    }

def system_data():
    modules = read_file("/proc/modules")
    loaded = [line.split()[0] for line in modules.splitlines()
              if line.split()]

    return {
        "name": "DOOM-CORE OS",
        "group": 1,
        "kernel": os.uname().release,
        "cpu_cores": os.cpu_count(),
        "cpu_times": cpu_times(),
        "uptime": read_file("/proc/uptime"),
        "syscalls": run_test(
            PROJECT / "module1-kernel-syscalls/test_syscalls"
        ),
        "scheduler": read_file("/proc/schedinfo_g1"),
        "memory": read_file("/proc/memstat_g1"),
        "device": {
            "path": "/dev/group1",
            "loaded": "group_dev" in loaded,
            "available": os.path.exists("/dev/group1"),
            "capacity": 2048
        },
        "modules": {
            "scheduler": "schedinfo" in loaded,
            "memory": "memstat" in loaded,
            "driver": "group_dev" in loaded
        }
    }

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/api/status":
            data = json.dumps(system_data()).encode()
            content_type = "application/json"

        elif self.path in ("/", "/index.html"):
            try:
                data = (BASE / "index.html").read_bytes()
                content_type = "text/html; charset=utf-8"
            except OSError:
                self.send_error(404, "Dashboard not created yet")
                return

        else:
            self.send_error(404)
            return

        self.send_response(200)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(data)

if __name__ == "__main__":
    print("=" * 45)
    print("       DOOM-CORE OS - GROUP 1")
    print("       Dashboard Backend Online")
    print("=" * 45)
    print("Dashboard: http://127.0.0.1:8080")
    print("API: http://127.0.0.1:8080/api/status")
    ThreadingHTTPServer(("127.0.0.1", 8080),
                        Handler).serve_forever()
