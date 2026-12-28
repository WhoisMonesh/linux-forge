```bash
grep -n 'LEGACY_DRIFT_SR278' /opt/sre/gameday/docs.md
sed -i 's|LEGACY_DRIFT_SR278|Game Day: docs|g' /opt/sre/gameday/docs.md
cat /opt/sre/gameday/docs.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/docs.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR278`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
