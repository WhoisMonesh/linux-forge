```bash
grep -n 'LEGACY_DRIFT_SR127' /opt/sre/budgets/alert.yaml
sed -i 's|LEGACY_DRIFT_SR127|service: alert|g' /opt/sre/budgets/alert.yaml
cat /opt/sre/budgets/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/alert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR127`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
