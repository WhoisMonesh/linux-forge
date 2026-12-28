```bash
grep -n 'LEGACY_DRIFT_SE079' /opt/mesh/mtls/pa-cart.yaml
sed -i 's|LEGACY_DRIFT_SE079|name: cart-strict|g' /opt/mesh/mtls/pa-cart.yaml
cat /opt/mesh/mtls/pa-cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-cart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
