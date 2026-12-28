```bash
grep -n 'LEGACY_DRIFT_SE310' /etc/vault/policies/meta.hcl
sed -i 's|LEGACY_DRIFT_SE310|secret/data/meta/*|g' /etc/vault/policies/meta.hcl
cat /etc/vault/policies/meta.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/meta.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE310`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
