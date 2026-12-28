```bash
grep -n 'LEGACY_DRIFT_SE295' /etc/vault/policies/ha.hcl
sed -i 's|LEGACY_DRIFT_SE295|secret/data/ha/*|g' /etc/vault/policies/ha.hcl
cat /etc/vault/policies/ha.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/ha.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE295`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
