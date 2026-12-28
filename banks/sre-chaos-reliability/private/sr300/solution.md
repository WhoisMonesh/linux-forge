```bash
grep -n 'LEGACY_DRIFT_SR300' /opt/sre/gameday/img.md
sed -i 's|LEGACY_DRIFT_SR300|Game Day: img|g' /opt/sre/gameday/img.md
cat /opt/sre/gameday/img.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/img.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR300`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
