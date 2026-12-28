```bash
sysctl -w net.ipv4.tcp_fin_timeout=15
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Shorten TCP FIN Timeout`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
