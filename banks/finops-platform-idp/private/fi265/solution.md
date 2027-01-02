```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/cart.yaml
sed -i 's|cost_center_unassigned|team: cart|g' /opt/idp/finops/cart.yaml
cat /opt/idp/finops/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cart.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
