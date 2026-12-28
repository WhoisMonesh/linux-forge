```bash
grep -n 'LEGACY_DRIFT_SE079' /opt/devsec/kyverno/cart.yaml
sed -i 's|LEGACY_DRIFT_SE079|name: enforce-cart|g' /opt/devsec/kyverno/cart.yaml
cat /opt/devsec/kyverno/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/cart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
