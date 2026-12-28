```bash
grep -n 'LEGACY_DRIFT_SR302' /opt/sre/gameday/inv.md
sed -i 's|LEGACY_DRIFT_SR302|Game Day: inv|g' /opt/sre/gameday/inv.md
cat /opt/sre/gameday/inv.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/inv.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR302`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
