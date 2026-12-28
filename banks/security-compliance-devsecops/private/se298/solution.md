```bash
grep -n 'LEGACY_DRIFT_SE298' /etc/vault/policies/iam.hcl
sed -i 's|LEGACY_DRIFT_SE298|secret/data/iam/*|g' /etc/vault/policies/iam.hcl
cat /etc/vault/policies/iam.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/iam.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE298`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
