```bash
grep -n 'LEGACY_DRIFT_SR228' /opt/sre/runbooks/geo.md
sed -i 's|LEGACY_DRIFT_SR228|Runbook: geo|g' /opt/sre/runbooks/geo.md
cat /opt/sre/runbooks/geo.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/geo.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR228`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
