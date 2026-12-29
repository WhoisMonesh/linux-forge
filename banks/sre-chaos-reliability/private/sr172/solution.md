```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/hook.yaml
sed -i 's|deprecated_slo_val|service: hook|g' /opt/sre/budgets/hook.yaml
cat /opt/sre/budgets/hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/hook.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
