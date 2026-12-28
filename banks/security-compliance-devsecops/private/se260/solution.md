```bash
grep -n 'LEGACY_DRIFT_SE260' /etc/vault/policies/blob.hcl
sed -i 's|LEGACY_DRIFT_SE260|secret/data/blob/*|g' /etc/vault/policies/blob.hcl
cat /etc/vault/policies/blob.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/blob.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE260`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
