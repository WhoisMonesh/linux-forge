```bash
grep -n 'package default_policy' /opt/devsec/opa/cart.rego
sed -i 's|package default_policy|package cart.authz|g' /opt/devsec/opa/cart.rego
cat /opt/devsec/opa/cart.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/cart.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
