```bash
grep -n 'LEGACY_DRIFT_SR273' /opt/sre/gameday/crm.md
sed -i 's|LEGACY_DRIFT_SR273|Game Day: crm|g' /opt/sre/gameday/crm.md
cat /opt/sre/gameday/crm.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/crm.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR273`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
