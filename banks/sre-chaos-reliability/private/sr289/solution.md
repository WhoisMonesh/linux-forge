```bash
grep -n 'LEGACY_DRIFT_SR289' /opt/sre/gameday/fw.md
sed -i 's|LEGACY_DRIFT_SR289|Game Day: fw|g' /opt/sre/gameday/fw.md
cat /opt/sre/gameday/fw.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/fw.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR289`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
