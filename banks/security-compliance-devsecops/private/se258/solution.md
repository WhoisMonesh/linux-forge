```bash
grep -n 'LEGACY_DRIFT_SE258' /etc/vault/policies/batch.hcl
sed -i 's|LEGACY_DRIFT_SE258|secret/data/batch/*|g' /etc/vault/policies/batch.hcl
cat /etc/vault/policies/batch.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/batch.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE258`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
