```bash
grep -n 'LEGACY_DRIFT_D008' /usr/local/bin/port-audit.sh
sed -i 's|LEGACY_DRIFT_D008|ss -tulpn|g' /usr/local/bin/port-audit.sh
chmod +x /usr/local/bin/port-audit.sh
ls -l /usr/local/bin/port-audit.sh && head -n 25 /usr/local/bin/port-audit.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/port-audit.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D008`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
