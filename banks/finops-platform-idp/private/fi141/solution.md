```bash
grep -n 'LEGACY_DRIFT_FI141' /opt/idp/keda/cart.yaml
sed -i 's|LEGACY_DRIFT_FI141|name: cart-scale|g' /opt/idp/keda/cart.yaml
cat /opt/idp/keda/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/cart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI141`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
