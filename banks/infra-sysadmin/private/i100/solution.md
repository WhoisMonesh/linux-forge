```bash
sysctl -w net.core.rmem_max=16777216
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Increase TCP Max Receive Buffer`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
