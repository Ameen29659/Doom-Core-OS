# DOOM-CORE OS
## Module 3 - Memory Management

Group Number: 1
Assigned Contributor: Ali Haider
Roll Number: 242801
Kernel: 5.15.180-G1-DOOM-CORE

## Features

- Real-time memory monitoring on request.
- Total, used and free RAM statistics.
- Low-memory warning below 72 MB of free RAM.
- Custom /proc/memstat_g1 interface.
- 72 MB memory allocation testing.
- Kernel module loading and unloading.

## Files

- memstat.c: Kernel memory monitoring module.
- memtest.c: Memory allocation testing program.
- Makefile: Compilation and cleanup instructions.

## Compilation

make

## Load Module

sudo insmod memstat.ko

## View Memory Statistics

cat /proc/memstat_g1

## Test Memory Allocation

./memtest & PID=$!; sleep 3; cat /proc/memstat_g1; wait "$PID"; cat /proc/memstat_g1

## Unload Module

sudo rmmod memstat

## Testing Results

Total Memory: 3884 MB
Used Memory Before Allocation: 1556 MB
Used Memory During Allocation: 1608 MB
Used Memory After Release: 1537 MB
Memory Recovered: 71 MB

## Verification

- Compilation: PASSED
- Module Loading: PASSED
- Memory Monitoring: PASSED
- Memory Allocation: PASSED
- Memory Release: PASSED
- Warning Logic: PASSED (temporary 3000 MB threshold)
- Original 72 MB Threshold Restored: PASSED
- Module Unloading: PASSED

Tested successfully on Ubuntu using VMware.
Actual memory exhaustion was not performed.
