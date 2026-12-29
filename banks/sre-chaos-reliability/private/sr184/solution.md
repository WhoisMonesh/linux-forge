```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/map.yaml
sed -i 's|deprecated_slo_val|service: map|g' /opt/sre/budgets/map.yaml
cat /opt/sre/budgets/map.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/map.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
