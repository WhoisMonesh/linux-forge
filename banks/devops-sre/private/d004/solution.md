```bash
grep -n 'LEGACY_DRIFT_D004' /usr/local/bin/uptime-log.sh
sed -i 's|LEGACY_DRIFT_D004|uptime|g' /usr/local/bin/uptime-log.sh
chmod +x /usr/local/bin/uptime-log.sh
ls -l /usr/local/bin/uptime-log.sh && head -n 25 /usr/local/bin/uptime-log.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/uptime-log.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D004`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
