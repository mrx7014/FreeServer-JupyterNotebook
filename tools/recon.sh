#!/bin/bash
echo "[*] Capabilities:"
grep Cap /proc/self/status
echo "[*] Sudoers:"
sudo -n -l 2>/dev/null || echo "No sudo access"
echo "[*] SUID binaries:"
find / -perm -4000 -type f 2>/dev/null
echo "[*] cgroups:"
cat /proc/1/cgroup
