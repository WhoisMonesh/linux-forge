```bash
grep -n 'LEGACY_DRIFT_SR017' /opt/chaos/pod/cart.yaml
sed -i 's|LEGACY_DRIFT_SR017|name: kill-cart|g' /opt/chaos/pod/cart.yaml
cat /opt/chaos/pod/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/cart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR017`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
