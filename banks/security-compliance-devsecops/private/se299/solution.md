```bash
grep -n 'LEGACY_DRIFT_SE299' /etc/vault/policies/idx.hcl
sed -i 's|LEGACY_DRIFT_SE299|secret/data/idx/*|g' /etc/vault/policies/idx.hcl
cat /etc/vault/policies/idx.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/idx.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE299`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
