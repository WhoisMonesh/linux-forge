```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/cert.yaml
sed -i 's|deprecated_slo_val|service: cert|g' /opt/sre/budgets/cert.yaml
cat /opt/sre/budgets/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cert.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
