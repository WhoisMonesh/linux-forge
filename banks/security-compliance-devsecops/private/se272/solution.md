```bash
grep -n 'LEGACY_DRIFT_SE272' /etc/vault/policies/core.hcl
sed -i 's|LEGACY_DRIFT_SE272|secret/data/core/*|g' /etc/vault/policies/core.hcl
cat /etc/vault/policies/core.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/core.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE272`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
