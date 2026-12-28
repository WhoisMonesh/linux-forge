```bash
grep -n 'LEGACY_DRIFT_SR276' /opt/sre/gameday/db.md
sed -i 's|LEGACY_DRIFT_SR276|Game Day: db|g' /opt/sre/gameday/db.md
cat /opt/sre/gameday/db.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/db.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR276`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
