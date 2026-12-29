```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/boot.yaml
sed -i 's|deprecated_slo_val|service: boot|g' /opt/sre/budgets/boot.yaml
cat /opt/sre/budgets/boot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/boot.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
