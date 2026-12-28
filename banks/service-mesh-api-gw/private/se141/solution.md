```bash
grep -n 'LEGACY_DRIFT_SE141' /etc/envoy/clusters/cart.yaml
sed -i 's|LEGACY_DRIFT_SE141|name: cart_cluster|g' /etc/envoy/clusters/cart.yaml
cat /etc/envoy/clusters/cart.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/cart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE141`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
