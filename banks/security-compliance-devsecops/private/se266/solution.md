```bash
grep -n 'LEGACY_DRIFT_SE266' /etc/vault/policies/cdn.hcl
sed -i 's|LEGACY_DRIFT_SE266|secret/data/cdn/*|g' /etc/vault/policies/cdn.hcl
cat /etc/vault/policies/cdn.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/cdn.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE266`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
