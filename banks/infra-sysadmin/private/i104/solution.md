```bash
sysctl -w vm.overcommit_memory=1
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Allow Overcommit Memory for Redis`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
