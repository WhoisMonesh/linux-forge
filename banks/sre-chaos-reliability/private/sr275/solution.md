```bash
grep -n 'LEGACY_DRIFT_SR275' /opt/sre/gameday/data.md
sed -i 's|LEGACY_DRIFT_SR275|Game Day: data|g' /opt/sre/gameday/data.md
cat /opt/sre/gameday/data.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/data.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR275`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
