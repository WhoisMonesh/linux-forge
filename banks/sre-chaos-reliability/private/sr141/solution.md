```bash
grep -n 'LEGACY_DRIFT_SR141' /opt/sre/budgets/cart.yaml
sed -i 's|LEGACY_DRIFT_SR141|service: cart|g' /opt/sre/budgets/cart.yaml
cat /opt/sre/budgets/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR141`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
