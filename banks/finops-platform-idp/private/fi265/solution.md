```bash
grep -n 'LEGACY_DRIFT_FI265' /opt/idp/finops/cart.yaml
sed -i 's|LEGACY_DRIFT_FI265|team: cart|g' /opt/idp/finops/cart.yaml
cat /opt/idp/finops/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI265`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
