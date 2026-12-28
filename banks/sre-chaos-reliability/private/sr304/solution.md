```bash
grep -n 'LEGACY_DRIFT_SR304' /opt/sre/gameday/key.md
sed -i 's|LEGACY_DRIFT_SR304|Game Day: key|g' /opt/sre/gameday/key.md
cat /opt/sre/gameday/key.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/key.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR304`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
