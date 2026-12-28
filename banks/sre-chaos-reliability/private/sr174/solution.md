```bash
grep -n 'LEGACY_DRIFT_SR174' /opt/sre/budgets/iam.yaml
sed -i 's|LEGACY_DRIFT_SR174|service: iam|g' /opt/sre/budgets/iam.yaml
cat /opt/sre/budgets/iam.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/iam.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR174`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
