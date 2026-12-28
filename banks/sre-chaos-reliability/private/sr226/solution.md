```bash
grep -n 'LEGACY_DRIFT_SR226' /opt/sre/runbooks/form.md
sed -i 's|LEGACY_DRIFT_SR226|Runbook: form|g' /opt/sre/runbooks/form.md
cat /opt/sre/runbooks/form.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/form.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR226`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
