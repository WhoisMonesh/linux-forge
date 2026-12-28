```bash
grep -n 'LEGACY_DRIFT_SR281' /opt/sre/gameday/evt.md
sed -i 's|LEGACY_DRIFT_SR281|Game Day: evt|g' /opt/sre/gameday/evt.md
cat /opt/sre/gameday/evt.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/evt.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR281`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
