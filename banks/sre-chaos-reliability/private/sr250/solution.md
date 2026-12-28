```bash
grep -n 'LEGACY_DRIFT_SR250' /opt/sre/gameday/adm.md
sed -i 's|LEGACY_DRIFT_SR250|Game Day: adm|g' /opt/sre/gameday/adm.md
cat /opt/sre/gameday/adm.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/adm.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR250`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
