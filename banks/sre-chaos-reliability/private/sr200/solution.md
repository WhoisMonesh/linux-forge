```bash
grep -n 'LEGACY_DRIFT_SR200' /opt/sre/runbooks/bus.md
sed -i 's|LEGACY_DRIFT_SR200|Runbook: bus|g' /opt/sre/runbooks/bus.md
cat /opt/sre/runbooks/bus.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/bus.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
