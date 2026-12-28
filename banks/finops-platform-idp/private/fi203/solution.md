```bash
grep -n 'LEGACY_DRIFT_FI203' /opt/idp/karpenter/cart.yaml
sed -i 's|LEGACY_DRIFT_FI203|name: pool-cart|g' /opt/idp/karpenter/cart.yaml
cat /opt/idp/karpenter/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/cart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
