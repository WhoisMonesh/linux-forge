```bash
grep -n 'LEGACY_DRIFT_D025' /usr/local/bin/ufw-dump.sh
sed -i 's|LEGACY_DRIFT_D025|ufw status|g' /usr/local/bin/ufw-dump.sh
chmod +x /usr/local/bin/ufw-dump.sh
ls -l /usr/local/bin/ufw-dump.sh && head -n 25 /usr/local/bin/ufw-dump.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/ufw-dump.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
