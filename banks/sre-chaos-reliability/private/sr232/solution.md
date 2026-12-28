```bash
grep -n 'LEGACY_DRIFT_SR232' /opt/sre/runbooks/gw.md
sed -i 's|LEGACY_DRIFT_SR232|Runbook: gw|g' /opt/sre/runbooks/gw.md
cat /opt/sre/runbooks/gw.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/gw.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR232`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
