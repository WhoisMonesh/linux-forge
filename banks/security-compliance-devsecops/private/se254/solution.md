```bash
grep -n 'LEGACY_DRIFT_SE254' /etc/vault/policies/arch.hcl
sed -i 's|LEGACY_DRIFT_SE254|secret/data/arch/*|g' /etc/vault/policies/arch.hcl
cat /etc/vault/policies/arch.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/arch.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE254`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
