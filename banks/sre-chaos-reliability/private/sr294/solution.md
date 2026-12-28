```bash
grep -n 'LEGACY_DRIFT_SR294' /opt/sre/gameday/gw.md
sed -i 's|LEGACY_DRIFT_SR294|Game Day: gw|g' /opt/sre/gameday/gw.md
cat /opt/sre/gameday/gw.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/gw.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR294`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
