```bash
grep -n 'legacy_drain_mode' /usr/local/bin/uptime-log.sh
sed -i 's|legacy_drain_mode|uptime|g' /usr/local/bin/uptime-log.sh
chmod +x /usr/local/bin/uptime-log.sh
ls -l /usr/local/bin/uptime-log.sh && head -n 25 /usr/local/bin/uptime-log.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/uptime-log.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
