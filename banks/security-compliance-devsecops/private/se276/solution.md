```bash
grep -n 'insecure_default_cfg' /etc/vault/policies/db.hcl
sed -i 's|insecure_default_cfg|secret/data/db/*|g' /etc/vault/policies/db.hcl
cat /etc/vault/policies/db.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/db.hcl` contained a drifted/misconfigured value (`insecure_default_cfg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
