```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/db.yaml
sed -i 's|deprecated_slo_val|service: db|g' /opt/sre/budgets/db.yaml
cat /opt/sre/budgets/db.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/db.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
