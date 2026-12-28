```bash
grep -n 'LEGACY_DRIFT_SR202' /opt/sre/runbooks/calc.md
sed -i 's|LEGACY_DRIFT_SR202|Runbook: calc|g' /opt/sre/runbooks/calc.md
cat /opt/sre/runbooks/calc.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/calc.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR202`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
