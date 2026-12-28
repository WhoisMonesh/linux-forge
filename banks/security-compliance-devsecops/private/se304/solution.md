```bash
grep -n 'LEGACY_DRIFT_SE304' /etc/vault/policies/key.hcl
sed -i 's|LEGACY_DRIFT_SE304|secret/data/key/*|g' /etc/vault/policies/key.hcl
cat /etc/vault/policies/key.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/key.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE304`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
