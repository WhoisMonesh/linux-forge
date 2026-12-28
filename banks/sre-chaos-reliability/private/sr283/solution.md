```bash
grep -n 'LEGACY_DRIFT_SR283' /opt/sre/gameday/fed.md
sed -i 's|LEGACY_DRIFT_SR283|Game Day: fed|g' /opt/sre/gameday/fed.md
cat /opt/sre/gameday/fed.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/fed.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR283`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
