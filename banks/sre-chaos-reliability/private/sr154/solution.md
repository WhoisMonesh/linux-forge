```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/docs.yaml
sed -i 's|deprecated_slo_val|service: docs|g' /opt/sre/budgets/docs.yaml
cat /opt/sre/budgets/docs.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/docs.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
