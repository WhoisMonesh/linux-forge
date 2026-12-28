```bash
grep -n 'LEGACY_DRIFT_SR201' /opt/sre/runbooks/cache.md
sed -i 's|LEGACY_DRIFT_SR201|Runbook: cache|g' /opt/sre/runbooks/cache.md
cat /opt/sre/runbooks/cache.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cache.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR201`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
