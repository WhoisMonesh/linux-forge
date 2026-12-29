```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/cache.yaml
sed -i 's|deprecated_slo_val|service: cache|g' /opt/sre/budgets/cache.yaml
cat /opt/sre/budgets/cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cache.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
