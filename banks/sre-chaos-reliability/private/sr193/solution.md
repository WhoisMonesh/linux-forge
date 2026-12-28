```bash
grep -n 'LEGACY_DRIFT_SR193' /opt/sre/runbooks/auth.md
sed -i 's|LEGACY_DRIFT_SR193|Runbook: auth|g' /opt/sre/runbooks/auth.md
cat /opt/sre/runbooks/auth.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/auth.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
