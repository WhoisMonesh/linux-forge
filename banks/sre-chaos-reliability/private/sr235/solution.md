```bash
grep -n 'LEGACY_DRIFT_SR235' /opt/sre/runbooks/hr.md
sed -i 's|LEGACY_DRIFT_SR235|Runbook: hr|g' /opt/sre/runbooks/hr.md
cat /opt/sre/runbooks/hr.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/hr.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR235`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
