```bash
grep -n 'LEGACY_DRIFT_SR222' /opt/sre/runbooks/file.md
sed -i 's|LEGACY_DRIFT_SR222|Runbook: file|g' /opt/sre/runbooks/file.md
cat /opt/sre/runbooks/file.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/file.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
