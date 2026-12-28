```bash
grep -n 'LEGACY_DRIFT_O081' /opt/sre/slos/etl-freshness.md
sed -i 's|LEGACY_DRIFT_O081|15m|g' /opt/sre/slos/etl-freshness.md
cat /opt/sre/slos/etl-freshness.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/etl-freshness.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
