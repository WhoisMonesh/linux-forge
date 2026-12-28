```bash
grep -n 'LEGACY_DRIFT_SE308' /etc/vault/policies/map.hcl
sed -i 's|LEGACY_DRIFT_SE308|secret/data/map/*|g' /etc/vault/policies/map.hcl
cat /etc/vault/policies/map.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/map.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE308`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
