# DOOM-CORE OS

### POWER BEGINS AT THE CORE

## Operating Systems Semester End Project

DOOM-CORE OS is a customized Linux-based operating
system project featuring kernel customization,
system calls, process scheduling, memory management,
device drivers and a live kernel monitoring dashboard.

## Group 01

| Name | Roll Number | Module Allocation |
|---|---|---|
| Ameen Bilal | 242681 | Modules 1 and 4 |
| Ali Huzaifa | 242690 | Module 2 |
| Ali Haider | 242801 | Module 3 |

## Development Environment

- Platform: Ubuntu 20.04.4 LTS
- Virtualization: VMware Workstation
- Architecture: x86_64
- Base Kernel: Linux 5.15.180
- Custom Kernel: 5.15.180-G1-DOOM-CORE
- RAM 5 GB
- CPU Cores: 2
- Compiler: GCC 9.4.0
- Backend: Python 3
- Frontend: HTML, CSS and JavaScript

## Module 1 - Kernel Build and System Calls

- Custom Linux kernel compilation
- Custom kernel identification
- System call 449: Process information
- System call 450: System information
- Process ID, parent ID,UID and priority
- System uptime, memory and CPU information

## Module 2 - Process Scheduler

- Kernel-level process monitoring
- Process scheduling information
- Process priorities and scheduling policies
- Voluntary and involuntary context switches
- Process information through /proc/schedinfo_g1

## Module 3 - Memory Management

- Kernel-level memory monitoring
- Total, used and free memory statistics
- Low-memory warning mechanism
- 72 MB memory allocation and release test
- Memory information through /proc/memstat_g1

## Module 4 - Device Driver and I/O

- Linux character device driver
- Device interface: /dev/group1
- Buffer capacity: 2048 bytes
- Buffered read and write operations
- Mutex-based synchronization
- GROUP_CLEAR and GROUP_GET_COUNT IOCTL commands
- Concurrent process access
- Boundary protection and error handling

## Kernel Control Center

The DOOM-CORE OS dashboardprovides live monitoring
of the custom kernel and its modules.

Features:

- Real-time CPU utilization
- Real-time RAM utilization
- Loki-inspired Core Timeline visualization
- Two-second telemetry refresh
- System call verification
- Searchable process scheduling table
- Memory status and warnings
- Device driver status
- System diagnostics
- Online and offline status indicators

The faint timeline branches and animated particle
are decorative. The bright CPU and RAM lines
represent actual system measurements.

## Repository Structure

- module1-kernel-syscalls/
- module2-scheduler/
- module3-memory-management/
- module4-device-driver/
- dashboard/
- results/
- start.sh
- stop.sh
- BUILDLOG.md

## Build Instructions

The custom DOOM-CORE kernel must already be
installed and running, with its matching prepared
kernel build directory available.

Verify the running kernel:

```bash
uname -r
```

Expected output:

```text
5.15.180-G1-DOOM-CORE
```

Build the kernel modules:

```bash
make -C module2-scheduler
make -C module3-memory-management
make -C module4-device-driver
```

Compile the system call test:

```bash
gcc -Wall module1-kernel-syscalls/test_syscalls.c \
-o module1-kernel-syscalls/test_syscalls
```

## Start DOOM-CORE OS

From the repository directory:

```bash
chmod +x start.sh stop.sh
./start.sh
```

The startup script verifies the custom kernel,
loads the kernel modules, tests the system calls,
starts the backend and launches the dashboard.

Dashboard address:

http://127.0.0.1:8080

## Stop DOOM-CORE OS

Close the dashboard browser tab and run:

```bash
./stop.sh
```

The shutdown script stops the backend and unloads
the kernel modules. The custom kernel remains active.

## Testing Results

| Test | Result |
|---tom kernel boot | PASS |
| System call 449 | PASS |
| System call 450 | PASS |
| Scheduler monitoring | PASS |
| Memory allocation and release | PASS |
| Low-memory warning | PASS |
| Device read and write | PASS |
| IOCTL operations | PASS |
| Concurrent device access | PASS |
| Device error handling | PASS |
| Dashboard connectivity | PASS |
| Live CPU and RAM telemetry | PASS |
| Integrated startup | PASS |
| Integrated shutdown | PASS |

## Project Status

All four modules have been implemented and
functionally tested. The custom kernel, dashboard
and control scripts have been integrated successfully.

## Development Disclosure

AI assistance was used during development,
debugging, testing and documentation.

## Repository

https://github.com/Ameen29659/Doom-Core-OS

---

DOOM-CORE OS | GROUP 01

POWER BEGINS AT THE CORE
