```bash
grep -n 'LEGACY_DRIFT_SR191' /opt/sre/runbooks/app.md
sed -i 's|LEGACY_DRIFT_SR191|Runbook: app|g' /opt/sre/runbooks/app.md
cat /opt/sre/runbooks/app.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/app.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR191`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
