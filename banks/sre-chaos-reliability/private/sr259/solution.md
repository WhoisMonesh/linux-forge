```bash
grep -n 'LEGACY_DRIFT_SR259' /opt/sre/gameday/bill.md
sed -i 's|LEGACY_DRIFT_SR259|Game Day: bill|g' /opt/sre/gameday/bill.md
cat /opt/sre/gameday/bill.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/bill.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR259`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
