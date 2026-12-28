```bash
grep -n 'LEGACY_DRIFT_SR263' /opt/sre/gameday/cache.md
sed -i 's|LEGACY_DRIFT_SR263|Game Day: cache|g' /opt/sre/gameday/cache.md
cat /opt/sre/gameday/cache.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/cache.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR263`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
