```bash
grep -n 'LEGACY_DRIFT_SR205' /opt/sre/runbooks/cert.md
sed -i 's|LEGACY_DRIFT_SR205|Runbook: cert|g' /opt/sre/runbooks/cert.md
cat /opt/sre/runbooks/cert.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cert.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
