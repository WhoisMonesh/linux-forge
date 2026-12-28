```bash
grep -n 'LEGACY_DRIFT_SE253' /etc/vault/policies/app.hcl
sed -i 's|LEGACY_DRIFT_SE253|secret/data/app/*|g' /etc/vault/policies/app.hcl
cat /etc/vault/policies/app.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/app.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE253`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
