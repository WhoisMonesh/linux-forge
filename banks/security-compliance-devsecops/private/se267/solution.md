```bash
grep -n 'LEGACY_DRIFT_SE267' /etc/vault/policies/cert.hcl
sed -i 's|LEGACY_DRIFT_SE267|secret/data/cert/*|g' /etc/vault/policies/cert.hcl
cat /etc/vault/policies/cert.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/cert.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE267`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
