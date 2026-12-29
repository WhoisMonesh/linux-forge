```bash
grep -n 'insecure_default_cfg' /etc/vault/policies/cache.hcl
sed -i 's|insecure_default_cfg|secret/data/cache/*|g' /etc/vault/policies/cache.hcl
cat /etc/vault/policies/cache.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/cache.hcl` contained a drifted/misconfigured value (`insecure_default_cfg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
