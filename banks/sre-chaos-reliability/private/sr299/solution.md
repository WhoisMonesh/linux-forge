```bash
grep -n 'LEGACY_DRIFT_SR299' /opt/sre/gameday/idx.md
sed -i 's|LEGACY_DRIFT_SR299|Game Day: idx|g' /opt/sre/gameday/idx.md
cat /opt/sre/gameday/idx.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/idx.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR299`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
