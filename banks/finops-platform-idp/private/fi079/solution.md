```bash
grep -n 'cost_center_unassigned' /opt/idp/crossplane/cart.yaml
sed -i 's|cost_center_unassigned|name: cart-db|g' /opt/idp/crossplane/cart.yaml
cat /opt/idp/crossplane/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/cart.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
