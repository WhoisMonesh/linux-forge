```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/cart.yaml
sed -i 's|deprecated_policy_val|team: cart|g' /opt/idp/finops/cart.yaml
cat /opt/idp/finops/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cart.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
