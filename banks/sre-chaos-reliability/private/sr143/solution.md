```bash
grep -n 'LEGACY_DRIFT_SR143' /opt/sre/budgets/cert.yaml
sed -i 's|LEGACY_DRIFT_SR143|service: cert|g' /opt/sre/budgets/cert.yaml
cat /opt/sre/budgets/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR143`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
