```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/blob.yaml
sed -i 's|deprecated_slo_val|service: blob|g' /opt/sre/budgets/blob.yaml
cat /opt/sre/budgets/blob.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/blob.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
