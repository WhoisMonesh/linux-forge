```bash
sysctl -w kernel.dmesg_restrict=1
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Restrict dmesg Access to Root`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
