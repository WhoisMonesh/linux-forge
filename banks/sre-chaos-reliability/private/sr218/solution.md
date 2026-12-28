```bash
grep -n 'LEGACY_DRIFT_SR218' /opt/sre/runbooks/etl.md
sed -i 's|LEGACY_DRIFT_SR218|Runbook: etl|g' /opt/sre/runbooks/etl.md
cat /opt/sre/runbooks/etl.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/etl.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
