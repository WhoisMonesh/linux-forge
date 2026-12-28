```bash
grep -n 'LEGACY_DRIFT_SR128' /opt/sre/budgets/api.yaml
sed -i 's|LEGACY_DRIFT_SR128|service: api|g' /opt/sre/budgets/api.yaml
cat /opt/sre/budgets/api.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/api.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR128`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
