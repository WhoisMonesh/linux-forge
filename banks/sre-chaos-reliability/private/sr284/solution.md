```bash
grep -n 'LEGACY_DRIFT_SR284' /opt/sre/gameday/file.md
sed -i 's|LEGACY_DRIFT_SR284|Game Day: file|g' /opt/sre/gameday/file.md
cat /opt/sre/gameday/file.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/file.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR284`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
