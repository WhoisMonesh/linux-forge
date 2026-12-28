```bash
grep -n 'LEGACY_DRIFT_SE250' /etc/vault/policies/adm.hcl
sed -i 's|LEGACY_DRIFT_SE250|secret/data/adm/*|g' /etc/vault/policies/adm.hcl
cat /etc/vault/policies/adm.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/adm.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE250`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
