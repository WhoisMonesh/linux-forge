```bash
grep -n 'legacy_drain_mode' /usr/local/bin/user-audit.sh
sed -i 's|legacy_drain_mode|/etc/passwd|g' /usr/local/bin/user-audit.sh
chmod +x /usr/local/bin/user-audit.sh
ls -l /usr/local/bin/user-audit.sh && head -n 25 /usr/local/bin/user-audit.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/user-audit.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
