```bash
sysctl -w kernel.randomize_va_space=2
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Enforce Full ASLR Memory Randomization`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
