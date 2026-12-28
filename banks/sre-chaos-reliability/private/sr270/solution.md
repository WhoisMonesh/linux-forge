```bash
grep -n 'LEGACY_DRIFT_SR270' /opt/sre/gameday/cli.md
sed -i 's|LEGACY_DRIFT_SR270|Game Day: cli|g' /opt/sre/gameday/cli.md
cat /opt/sre/gameday/cli.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/cli.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR270`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
