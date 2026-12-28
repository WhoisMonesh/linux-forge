```bash
grep -n 'LEGACY_DRIFT_SE265' /etc/apisix/upstreams/cart.yaml
sed -i 's|LEGACY_DRIFT_SE265|id: cart-up|g' /etc/apisix/upstreams/cart.yaml
cat /etc/apisix/upstreams/cart.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/cart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE265`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
