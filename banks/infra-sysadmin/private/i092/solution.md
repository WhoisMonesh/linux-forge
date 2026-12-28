```bash
sysctl -w net.core.somaxconn=4096
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Raise Socket Listen Backlog`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
