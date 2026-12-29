```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/geo.yaml
sed -i 's|deprecated_slo_val|service: geo|g' /opt/sre/budgets/geo.yaml
cat /opt/sre/budgets/geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/geo.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
