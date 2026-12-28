```bash
grep -n 'LEGACY_DRIFT_SR288' /opt/sre/gameday/form.md
sed -i 's|LEGACY_DRIFT_SR288|Game Day: form|g' /opt/sre/gameday/form.md
cat /opt/sre/gameday/form.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/form.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR288`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
