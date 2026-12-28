```bash
grep -n 'LEGACY_DRIFT_SE203' /etc/kong/routes/cart.yaml
sed -i 's|LEGACY_DRIFT_SE203|name: cart-svc|g' /etc/kong/routes/cart.yaml
cat /etc/kong/routes/cart.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/cart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
