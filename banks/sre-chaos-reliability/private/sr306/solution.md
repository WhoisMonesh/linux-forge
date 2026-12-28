```bash
grep -n 'LEGACY_DRIFT_SR306' /opt/sre/gameday/log.md
sed -i 's|LEGACY_DRIFT_SR306|Game Day: log|g' /opt/sre/gameday/log.md
cat /opt/sre/gameday/log.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/log.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR306`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
