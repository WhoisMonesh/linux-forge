```bash
grep -n 'legacy_drain_mode' /usr/local/bin/mem-report.sh
sed -i 's|legacy_drain_mode|free -h|g' /usr/local/bin/mem-report.sh
chmod +x /usr/local/bin/mem-report.sh
ls -l /usr/local/bin/mem-report.sh && head -n 25 /usr/local/bin/mem-report.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/mem-report.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
