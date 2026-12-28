```bash
grep -n 'LEGACY_DRIFT_SE263' /etc/vault/policies/cache.hcl
sed -i 's|LEGACY_DRIFT_SE263|secret/data/cache/*|g' /etc/vault/policies/cache.hcl
cat /etc/vault/policies/cache.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/cache.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE263`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
