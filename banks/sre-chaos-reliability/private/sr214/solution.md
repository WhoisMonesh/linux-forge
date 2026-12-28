```bash
grep -n 'LEGACY_DRIFT_SR214' /opt/sre/runbooks/db.md
sed -i 's|LEGACY_DRIFT_SR214|Runbook: db|g' /opt/sre/runbooks/db.md
cat /opt/sre/runbooks/db.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/db.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR214`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
