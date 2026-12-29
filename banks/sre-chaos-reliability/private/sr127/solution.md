```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/alert.yaml
sed -i 's|deprecated_slo_val|service: alert|g' /opt/sre/budgets/alert.yaml
cat /opt/sre/budgets/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/alert.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
