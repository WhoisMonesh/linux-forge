```bash
grep -n 'LEGACY_DRIFT_SE285' /etc/vault/policies/fin.hcl
sed -i 's|LEGACY_DRIFT_SE285|secret/data/fin/*|g' /etc/vault/policies/fin.hcl
cat /etc/vault/policies/fin.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/fin.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE285`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
