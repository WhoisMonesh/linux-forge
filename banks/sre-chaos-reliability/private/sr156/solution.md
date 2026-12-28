```bash
grep -n 'LEGACY_DRIFT_SR156' /opt/sre/budgets/etl.yaml
sed -i 's|LEGACY_DRIFT_SR156|service: etl|g' /opt/sre/budgets/etl.yaml
cat /opt/sre/budgets/etl.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/etl.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR156`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
