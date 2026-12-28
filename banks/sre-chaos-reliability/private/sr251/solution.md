```bash
grep -n 'LEGACY_DRIFT_SR251' /opt/sre/gameday/alert.md
sed -i 's|LEGACY_DRIFT_SR251|Game Day: alert|g' /opt/sre/gameday/alert.md
cat /opt/sre/gameday/alert.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/alert.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR251`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
