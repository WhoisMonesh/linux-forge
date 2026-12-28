```bash
grep -n 'LEGACY_DRIFT_FI079' /opt/idp/crossplane/cart.yaml
sed -i 's|LEGACY_DRIFT_FI079|name: cart-db|g' /opt/idp/crossplane/cart.yaml
cat /opt/idp/crossplane/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/cart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
