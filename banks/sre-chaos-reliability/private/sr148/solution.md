```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/core.yaml
sed -i 's|deprecated_slo_val|service: core|g' /opt/sre/budgets/core.yaml
cat /opt/sre/budgets/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/core.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
