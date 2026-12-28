```bash
grep -n 'LEGACY_DRIFT_O029' /opt/logging/postgres-slow.yml
sed -i 's|LEGACY_DRIFT_O029|name: postgres-slow|g' /opt/logging/postgres-slow.yml
cat /opt/logging/postgres-slow.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/postgres-slow.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
