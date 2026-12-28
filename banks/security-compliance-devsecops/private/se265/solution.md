```bash
grep -n 'LEGACY_DRIFT_SE265' /etc/vault/policies/cart.hcl
sed -i 's|LEGACY_DRIFT_SE265|secret/data/cart/*|g' /etc/vault/policies/cart.hcl
cat /etc/vault/policies/cart.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/cart.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE265`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
