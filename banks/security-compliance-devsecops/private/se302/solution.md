```bash
grep -n 'LEGACY_DRIFT_SE302' /etc/vault/policies/inv.hcl
sed -i 's|LEGACY_DRIFT_SE302|secret/data/inv/*|g' /etc/vault/policies/inv.hcl
cat /etc/vault/policies/inv.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/inv.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE302`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
