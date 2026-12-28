```bash
grep -n 'LEGACY_DRIFT_SR164' /opt/sre/budgets/form.yaml
sed -i 's|LEGACY_DRIFT_SR164|service: form|g' /opt/sre/budgets/form.yaml
cat /opt/sre/budgets/form.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/form.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR164`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
