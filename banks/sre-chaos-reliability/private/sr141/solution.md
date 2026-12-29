```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/cart.yaml
sed -i 's|deprecated_slo_val|service: cart|g' /opt/sre/budgets/cart.yaml
cat /opt/sre/budgets/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cart.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
