```bash
grep -n 'legacy_drain_mode' /usr/local/bin/port-audit.sh
sed -i 's|legacy_drain_mode|ss -tulpn|g' /usr/local/bin/port-audit.sh
chmod +x /usr/local/bin/port-audit.sh
ls -l /usr/local/bin/port-audit.sh && head -n 25 /usr/local/bin/port-audit.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/port-audit.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
