```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/key.yaml
sed -i 's|deprecated_slo_val|service: key|g' /opt/sre/budgets/key.yaml
cat /opt/sre/budgets/key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/key.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
