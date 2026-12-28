```bash
grep -n 'LEGACY_DRIFT_SR158' /opt/sre/budgets/exp.yaml
sed -i 's|LEGACY_DRIFT_SR158|service: exp|g' /opt/sre/budgets/exp.yaml
cat /opt/sre/budgets/exp.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/exp.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR158`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
