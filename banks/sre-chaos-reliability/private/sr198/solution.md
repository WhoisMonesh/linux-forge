```bash
grep -n 'LEGACY_DRIFT_SR198' /opt/sre/runbooks/blob.md
sed -i 's|LEGACY_DRIFT_SR198|Runbook: blob|g' /opt/sre/runbooks/blob.md
cat /opt/sre/runbooks/blob.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/blob.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR198`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
