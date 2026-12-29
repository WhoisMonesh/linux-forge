```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/acct.yaml
sed -i 's|deprecated_slo_val|service: acct|g' /opt/sre/budgets/acct.yaml
cat /opt/sre/budgets/acct.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/acct.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
