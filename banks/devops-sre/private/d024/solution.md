```bash
grep -n 'LEGACY_DRIFT_D024' /usr/local/bin/route-dump.sh
sed -i 's|LEGACY_DRIFT_D024|ip route|g' /usr/local/bin/route-dump.sh
chmod +x /usr/local/bin/route-dump.sh
ls -l /usr/local/bin/route-dump.sh && head -n 25 /usr/local/bin/route-dump.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/route-dump.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
