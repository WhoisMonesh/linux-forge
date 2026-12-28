```bash
sysctl -w net.ipv6.conf.all.disable_ipv6=1
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Disable IPv6 Across All Interfaces`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
