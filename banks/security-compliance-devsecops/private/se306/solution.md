```bash
grep -n 'LEGACY_DRIFT_SE306' /etc/vault/policies/log.hcl
sed -i 's|LEGACY_DRIFT_SE306|secret/data/log/*|g' /etc/vault/policies/log.hcl
cat /etc/vault/policies/log.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/log.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE306`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
