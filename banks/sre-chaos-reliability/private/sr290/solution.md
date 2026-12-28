```bash
grep -n 'LEGACY_DRIFT_SR290' /opt/sre/gameday/geo.md
sed -i 's|LEGACY_DRIFT_SR290|Game Day: geo|g' /opt/sre/gameday/geo.md
cat /opt/sre/gameday/geo.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/geo.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
