```bash
sysctl -w kernel.kptr_restrict=2
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Hide Kernel Pointers from All Users`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
