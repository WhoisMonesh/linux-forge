```bash
grep -n 'LEGACY_DRIFT_SR173' /opt/sre/budgets/hr.yaml
sed -i 's|LEGACY_DRIFT_SR173|service: hr|g' /opt/sre/budgets/hr.yaml
cat /opt/sre/budgets/hr.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/hr.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR173`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
