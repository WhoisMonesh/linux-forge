```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/arch.yaml
sed -i 's|deprecated_slo_val|service: arch|g' /opt/sre/budgets/arch.yaml
cat /opt/sre/budgets/arch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/arch.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
