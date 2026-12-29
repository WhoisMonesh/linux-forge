```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/inv.yaml
sed -i 's|deprecated_slo_val|service: inv|g' /opt/sre/budgets/inv.yaml
cat /opt/sre/budgets/inv.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/inv.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
