```bash
grep -n 'LEGACY_DRIFT_SR190' /opt/sre/runbooks/api.md
sed -i 's|LEGACY_DRIFT_SR190|Runbook: api|g' /opt/sre/runbooks/api.md
cat /opt/sre/runbooks/api.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/api.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
