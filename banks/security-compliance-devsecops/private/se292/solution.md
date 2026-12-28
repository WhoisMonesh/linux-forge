```bash
grep -n 'LEGACY_DRIFT_SE292' /etc/vault/policies/gql.hcl
sed -i 's|LEGACY_DRIFT_SE292|secret/data/gql/*|g' /etc/vault/policies/gql.hcl
cat /etc/vault/policies/gql.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/gql.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE292`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
