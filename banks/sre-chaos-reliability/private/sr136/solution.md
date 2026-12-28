```bash
grep -n 'LEGACY_DRIFT_SR136' /opt/sre/budgets/blob.yaml
sed -i 's|LEGACY_DRIFT_SR136|service: blob|g' /opt/sre/budgets/blob.yaml
cat /opt/sre/budgets/blob.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/blob.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR136`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
