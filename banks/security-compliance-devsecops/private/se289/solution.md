```bash
grep -n 'LEGACY_DRIFT_SE289' /etc/vault/policies/fw.hcl
sed -i 's|LEGACY_DRIFT_SE289|secret/data/fw/*|g' /etc/vault/policies/fw.hcl
cat /etc/vault/policies/fw.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/fw.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE289`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
