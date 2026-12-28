```bash
sysctl -w net.ipv4.icmp_echo_ignore_all=1
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Ignore All ICMP Echo Requests`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
