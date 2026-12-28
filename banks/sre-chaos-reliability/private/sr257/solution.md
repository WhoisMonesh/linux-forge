```bash
grep -n 'LEGACY_DRIFT_SR257' /opt/sre/gameday/bak.md
sed -i 's|LEGACY_DRIFT_SR257|Game Day: bak|g' /opt/sre/gameday/bak.md
cat /opt/sre/gameday/bak.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/bak.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR257`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
