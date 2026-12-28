```bash
grep -n 'LEGACY_DRIFT_SR175' /opt/sre/budgets/idx.yaml
sed -i 's|LEGACY_DRIFT_SR175|service: idx|g' /opt/sre/budgets/idx.yaml
cat /opt/sre/budgets/idx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/idx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR175`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
