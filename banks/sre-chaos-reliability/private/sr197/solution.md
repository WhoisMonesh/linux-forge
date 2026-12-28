```bash
grep -n 'LEGACY_DRIFT_SR197' /opt/sre/runbooks/bill.md
sed -i 's|LEGACY_DRIFT_SR197|Runbook: bill|g' /opt/sre/runbooks/bill.md
cat /opt/sre/runbooks/bill.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/bill.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR197`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
