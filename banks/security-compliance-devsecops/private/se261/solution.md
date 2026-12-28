```bash
grep -n 'LEGACY_DRIFT_SE261' /etc/vault/policies/boot.hcl
sed -i 's|LEGACY_DRIFT_SE261|secret/data/boot/*|g' /etc/vault/policies/boot.hcl
cat /etc/vault/policies/boot.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/boot.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE261`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
