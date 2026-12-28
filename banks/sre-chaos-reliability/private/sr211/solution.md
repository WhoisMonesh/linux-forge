```bash
grep -n 'LEGACY_DRIFT_SR211' /opt/sre/runbooks/crm.md
sed -i 's|LEGACY_DRIFT_SR211|Runbook: crm|g' /opt/sre/runbooks/crm.md
cat /opt/sre/runbooks/crm.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/crm.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR211`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
