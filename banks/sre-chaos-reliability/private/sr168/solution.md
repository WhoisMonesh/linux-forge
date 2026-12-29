```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/gql.yaml
sed -i 's|deprecated_slo_val|service: gql|g' /opt/sre/budgets/gql.yaml
cat /opt/sre/budgets/gql.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/gql.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
