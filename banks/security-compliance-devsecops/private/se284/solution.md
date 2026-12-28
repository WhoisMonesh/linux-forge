```bash
grep -n 'LEGACY_DRIFT_SE284' /etc/vault/policies/file.hcl
sed -i 's|LEGACY_DRIFT_SE284|secret/data/file/*|g' /etc/vault/policies/file.hcl
cat /etc/vault/policies/file.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/file.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE284`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
