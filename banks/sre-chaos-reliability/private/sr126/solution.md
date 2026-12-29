```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/adm.yaml
sed -i 's|deprecated_slo_val|service: adm|g' /opt/sre/budgets/adm.yaml
cat /opt/sre/budgets/adm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/adm.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
