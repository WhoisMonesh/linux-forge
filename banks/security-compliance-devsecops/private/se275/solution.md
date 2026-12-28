```bash
grep -n 'LEGACY_DRIFT_SE275' /etc/vault/policies/data.hcl
sed -i 's|LEGACY_DRIFT_SE275|secret/data/data/*|g' /etc/vault/policies/data.hcl
cat /etc/vault/policies/data.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/data.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE275`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
