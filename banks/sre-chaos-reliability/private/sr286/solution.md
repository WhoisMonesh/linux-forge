```bash
grep -n 'LEGACY_DRIFT_SR286' /opt/sre/gameday/flag.md
sed -i 's|LEGACY_DRIFT_SR286|Game Day: flag|g' /opt/sre/gameday/flag.md
cat /opt/sre/gameday/flag.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/flag.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR286`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
