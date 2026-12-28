```bash
grep -n 'LEGACY_DRIFT_SR196' /opt/sre/runbooks/batch.md
sed -i 's|LEGACY_DRIFT_SR196|Runbook: batch|g' /opt/sre/runbooks/batch.md
cat /opt/sre/runbooks/batch.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/batch.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
