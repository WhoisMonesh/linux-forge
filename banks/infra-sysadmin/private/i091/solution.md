```bash
sysctl -w net.ipv4.ip_forward=1
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Enable IPv4 Packet Forwarding`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
