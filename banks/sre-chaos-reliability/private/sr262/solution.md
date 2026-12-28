```bash
grep -n 'LEGACY_DRIFT_SR262' /opt/sre/gameday/bus.md
sed -i 's|LEGACY_DRIFT_SR262|Game Day: bus|g' /opt/sre/gameday/bus.md
cat /opt/sre/gameday/bus.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/bus.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR262`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
