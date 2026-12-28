```bash
sysctl -w fs.inotify.max_user_watches=524288
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Increase Inotify Watch Limit`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
