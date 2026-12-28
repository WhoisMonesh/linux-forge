```bash
grep -n 'LEGACY_DRIFT_SR134' /opt/sre/budgets/batch.yaml
sed -i 's|LEGACY_DRIFT_SR134|service: batch|g' /opt/sre/budgets/batch.yaml
cat /opt/sre/budgets/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/batch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR134`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
