```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/edge.yaml
sed -i 's|deprecated_slo_val|service: edge|g' /opt/sre/budgets/edge.yaml
cat /opt/sre/budgets/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/edge.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
