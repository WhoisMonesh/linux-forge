```bash
grep -n 'LEGACY_DRIFT_SE300' /etc/vault/policies/img.hcl
sed -i 's|LEGACY_DRIFT_SE300|secret/data/img/*|g' /etc/vault/policies/img.hcl
cat /etc/vault/policies/img.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/img.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE300`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
