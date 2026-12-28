```bash
grep -n 'LEGACY_DRIFT_D023' /usr/local/bin/ip-dump.sh
sed -i 's|LEGACY_DRIFT_D023|ip addr|g' /usr/local/bin/ip-dump.sh
chmod +x /usr/local/bin/ip-dump.sh
ls -l /usr/local/bin/ip-dump.sh && head -n 25 /usr/local/bin/ip-dump.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/ip-dump.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D023`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
