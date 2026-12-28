```bash
grep -n 'LEGACY_DRIFT_SR204' /opt/sre/runbooks/cdn.md
sed -i 's|LEGACY_DRIFT_SR204|Runbook: cdn|g' /opt/sre/runbooks/cdn.md
cat /opt/sre/runbooks/cdn.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cdn.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
