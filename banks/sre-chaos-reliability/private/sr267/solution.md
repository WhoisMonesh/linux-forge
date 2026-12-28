```bash
grep -n 'LEGACY_DRIFT_SR267' /opt/sre/gameday/cert.md
sed -i 's|LEGACY_DRIFT_SR267|Game Day: cert|g' /opt/sre/gameday/cert.md
cat /opt/sre/gameday/cert.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/cert.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR267`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
