```bash
grep -n 'LEGACY_DRIFT_SR258' /opt/sre/gameday/batch.md
sed -i 's|LEGACY_DRIFT_SR258|Game Day: batch|g' /opt/sre/gameday/batch.md
cat /opt/sre/gameday/batch.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/batch.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR258`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
