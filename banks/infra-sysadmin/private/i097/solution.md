```bash
sysctl -w net.ipv4.tcp_syncookies=1
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Ensure TCP SYN Cookies Enabled`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
