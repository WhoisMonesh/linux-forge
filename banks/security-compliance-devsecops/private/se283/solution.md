```bash
grep -n 'LEGACY_DRIFT_SE283' /etc/vault/policies/fed.hcl
sed -i 's|LEGACY_DRIFT_SE283|secret/data/fed/*|g' /etc/vault/policies/fed.hcl
cat /etc/vault/policies/fed.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/fed.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE283`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
