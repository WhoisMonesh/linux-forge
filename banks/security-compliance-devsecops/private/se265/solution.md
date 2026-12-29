```bash
grep -n 'insecure_default_cfg' /etc/vault/policies/cart.hcl
sed -i 's|insecure_default_cfg|secret/data/cart/*|g' /etc/vault/policies/cart.hcl
cat /etc/vault/policies/cart.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/cart.hcl` contained a drifted/misconfigured value (`insecure_default_cfg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
