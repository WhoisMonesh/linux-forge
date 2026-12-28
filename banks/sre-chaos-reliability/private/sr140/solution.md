```bash
grep -n 'LEGACY_DRIFT_SR140' /opt/sre/budgets/calc.yaml
sed -i 's|LEGACY_DRIFT_SR140|service: calc|g' /opt/sre/budgets/calc.yaml
cat /opt/sre/budgets/calc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/calc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR140`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
