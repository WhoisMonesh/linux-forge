```bash
grep -n 'insecure_default_cfg' /etc/vault/policies/gql.hcl
sed -i 's|insecure_default_cfg|secret/data/gql/*|g' /etc/vault/policies/gql.hcl
cat /etc/vault/policies/gql.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/gql.hcl` contained a drifted/misconfigured value (`insecure_default_cfg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
