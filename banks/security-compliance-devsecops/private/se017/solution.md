```bash
grep -n 'package legacy_se017' /opt/devsec/opa/cart.rego
sed -i 's|package legacy_se017|package cart.authz|g' /opt/devsec/opa/cart.rego
cat /opt/devsec/opa/cart.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/cart.rego` contained a drifted/misconfigured value (`package legacy_se017`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
