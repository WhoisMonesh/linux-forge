```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/iam.yaml
sed -i 's|deprecated_slo_val|service: iam|g' /opt/sre/budgets/iam.yaml
cat /opt/sre/budgets/iam.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/iam.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
