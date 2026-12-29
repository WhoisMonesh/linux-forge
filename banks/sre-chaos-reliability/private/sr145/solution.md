```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/ci.yaml
sed -i 's|deprecated_slo_val|service: ci|g' /opt/sre/budgets/ci.yaml
cat /opt/sre/budgets/ci.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/ci.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
