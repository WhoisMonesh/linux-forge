```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/fw.yaml
sed -i 's|deprecated_slo_val|service: fw|g' /opt/sre/budgets/fw.yaml
cat /opt/sre/budgets/fw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/fw.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
