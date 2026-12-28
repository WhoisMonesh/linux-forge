```bash
grep -n 'LEGACY_DRIFT_SE251' /etc/vault/policies/alert.hcl
sed -i 's|LEGACY_DRIFT_SE251|secret/data/alert/*|g' /etc/vault/policies/alert.hcl
cat /etc/vault/policies/alert.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/alert.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE251`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
