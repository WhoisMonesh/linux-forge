```bash
grep -n 'LEGACY_DRIFT_SE276' /etc/vault/policies/db.hcl
sed -i 's|LEGACY_DRIFT_SE276|secret/data/db/*|g' /etc/vault/policies/db.hcl
cat /etc/vault/policies/db.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/db.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE276`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
