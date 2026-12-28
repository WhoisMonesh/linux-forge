```bash
sysctl -w net.ipv4.conf.all.rp_filter=1
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Enforce Reverse Path Filtering`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
