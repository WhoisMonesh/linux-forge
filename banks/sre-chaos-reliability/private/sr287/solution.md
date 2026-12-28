```bash
grep -n 'LEGACY_DRIFT_SR287' /opt/sre/gameday/flow.md
sed -i 's|LEGACY_DRIFT_SR287|Game Day: flow|g' /opt/sre/gameday/flow.md
cat /opt/sre/gameday/flow.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/flow.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR287`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
