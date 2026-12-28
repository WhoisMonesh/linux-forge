```bash
grep -n 'LEGACY_DRIFT_SE252' /etc/vault/policies/api.hcl
sed -i 's|LEGACY_DRIFT_SE252|secret/data/api/*|g' /etc/vault/policies/api.hcl
cat /etc/vault/policies/api.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/api.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE252`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
