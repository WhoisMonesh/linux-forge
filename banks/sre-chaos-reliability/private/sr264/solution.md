```bash
grep -n 'LEGACY_DRIFT_SR264' /opt/sre/gameday/calc.md
sed -i 's|LEGACY_DRIFT_SR264|Game Day: calc|g' /opt/sre/gameday/calc.md
cat /opt/sre/gameday/calc.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/calc.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR264`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
