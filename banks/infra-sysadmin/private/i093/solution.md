```bash
sysctl -w vm.swappiness=10
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Lower Swappiness for DB Workloads`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
