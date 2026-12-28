```bash
grep -n 'LEGACY_DRIFT_SR253' /opt/sre/gameday/app.md
sed -i 's|LEGACY_DRIFT_SR253|Game Day: app|g' /opt/sre/gameday/app.md
cat /opt/sre/gameday/app.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/app.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR253`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
