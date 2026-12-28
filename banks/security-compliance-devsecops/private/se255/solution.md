```bash
grep -n 'LEGACY_DRIFT_SE255' /etc/vault/policies/auth.hcl
sed -i 's|LEGACY_DRIFT_SE255|secret/data/auth/*|g' /etc/vault/policies/auth.hcl
cat /etc/vault/policies/auth.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/auth.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE255`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
