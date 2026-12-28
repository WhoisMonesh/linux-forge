```bash
grep -n 'LEGACY_DRIFT_SR161' /opt/sre/budgets/fin.yaml
sed -i 's|LEGACY_DRIFT_SR161|service: fin|g' /opt/sre/budgets/fin.yaml
cat /opt/sre/budgets/fin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/fin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
