```bash
grep -n 'LEGACY_DRIFT_SR301' /opt/sre/gameday/ing.md
sed -i 's|LEGACY_DRIFT_SR301|Game Day: ing|g' /opt/sre/gameday/ing.md
cat /opt/sre/gameday/ing.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/ing.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR301`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
