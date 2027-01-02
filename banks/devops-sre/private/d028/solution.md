```bash
grep -n 'legacy_drain_mode' /usr/local/bin/secret-scan.sh
sed -i 's|legacy_drain_mode|chmod 0600|g' /usr/local/bin/secret-scan.sh
chmod +x /usr/local/bin/secret-scan.sh
ls -l /usr/local/bin/secret-scan.sh && head -n 25 /usr/local/bin/secret-scan.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/secret-scan.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
