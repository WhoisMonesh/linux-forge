```bash
grep -n 'LEGACY_DRIFT_SR280' /opt/sre/gameday/etl.md
sed -i 's|LEGACY_DRIFT_SR280|Game Day: etl|g' /opt/sre/gameday/etl.md
cat /opt/sre/gameday/etl.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/etl.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
