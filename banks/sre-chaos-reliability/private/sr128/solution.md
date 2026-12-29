```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/api.yaml
sed -i 's|deprecated_slo_val|service: api|g' /opt/sre/budgets/api.yaml
cat /opt/sre/budgets/api.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/api.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
