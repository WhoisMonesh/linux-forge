```bash
sysctl -w fs.file-max=2097152
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Raise Global Open File Limit`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
