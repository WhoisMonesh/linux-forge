```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/bus.yaml
sed -i 's|deprecated_slo_val|service: bus|g' /opt/sre/budgets/bus.yaml
cat /opt/sre/budgets/bus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/bus.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
